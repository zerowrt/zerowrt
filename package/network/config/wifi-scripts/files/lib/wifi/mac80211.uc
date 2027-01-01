#!/usr/bin/env ucode
import { readfile } from "fs";
import * as uci from 'uci';
import { board_wlan } from 'wifi.utils';

const bands_order = [ "60G", "6G", "5G", "2G" ];
const htmode_order = [ "EHT", "HE", "VHT", "HT" ];

let wlan = board_wlan();
if (!wlan)
	exit(0);

function provision_country_get() {
	let provision;

	try {
		provision = import("provision");
	} catch (e) {
		return;
	}

	let ctx = provision.open();
	if (!ctx)
		return;

	ctx.init();

	return ctx.get("wireless.country");
}

let provision_country = provision_country_get();

let idx = 0;
let commit;

let config = uci.cursor().get_all("wireless") ?? {};

function radio_section(path, macaddr, phy, radio) {
	for (let name, s in config) {
		if (s[".type"] != "wifi-device")
			continue;
		if (radio != null && int(s.radio) != radio)
			continue;
		if (s.macaddr && lc(s.macaddr) == lc(macaddr))
			return name;
		if (s.phy == phy)
			return name;
		if (!s.path || !path)
			continue;
		if (substr(s.path, -length(path)) == path)
			return name;
	}
}

// Same-band radios need distinct SSIDs, so count them before generating any.
let band_total = {};
let band_seen = {};
for (let phy_name, phy in wlan) {
	let info = phy.info;
	if (!info || !length(info.bands) || !phy.path)
		continue;

	let radios = length(info.radios) > 0 ? info.radios : [{ bands: info.bands }];
	for (let radio in radios) {
		let band_name = filter(bands_order, (b) => radio.bands[b])[0];
		if (band_name)
			band_total[lc(band_name)] = (band_total[lc(band_name)] ?? 0) + 1;
	}
}
for (let name, s in config) {
	if (s[".type"] == "wifi-device" && s.band)
		band_seen[lc(s.band)] = (band_seen[lc(s.band)] ?? 0) + 1;
}

for (let phy_name, phy in wlan) {
	let info = phy.info;
	if (!info || !length(info.bands))
		continue;

	let radios = length(info.radios) > 0 ? info.radios : [{ bands: info.bands }];
	for (let radio in radios) {
		while (config[`radio${idx}`])
			idx++;
		let name = "radio" + idx;

		let s = "wireless." + name;
		let si = "wireless.default_" + name;

		let band_name = filter(bands_order, (b) => radio.bands[b])[0];
		if (!band_name)
			continue;

		let band = info.bands[band_name];
		let rband = radio.bands[band_name];
		let channel = rband.default_channel ?? "auto";

		let width = band.max_width;
		if (band_name == "2G")
			width = 20;
		else if (width > 80)
			width = 80;

		let htmode = filter(htmode_order, (m) => band[lc(m)])[0];
		if (htmode)
			htmode += width;
		else
			htmode = "NOHT";

		if (!phy.path)
			continue;

		let macaddr = trim(readfile(`/sys/class/ieee80211/${phy_name}/macaddress`));
		let existing = radio_section(phy.path, macaddr, phy_name, radio.index);
		if (existing) {
			// Clamp retained 160 MHz to the radio maximum; exceeding it kills the AP.
			let mode = match(config[existing].htmode ?? "", /^([A-Z]+)160$/);
			if (mode && band.max_width < 160) {
				let clamped = mode[1] + band.max_width;
				system(`logger -t wifi "clamping ${existing} htmode ${config[existing].htmode} to ${clamped}: radio maximum is ${band.max_width} MHz"`);
				print(`set wireless.${existing}.htmode='${clamped}'\n`);
				config[existing].htmode = clamped;
				commit = true;
			}
			continue;
		}

		let id = `phy='${phy_name}'`;
		if (match(phy_name, /^phy[0-9]/))
			id = `path='${phy.path}'`;

		band_name = lc(band_name);

		let country, encryption, defaults, num_global_macaddr;
		if (band_name == '6g') {
			country = '00';
			encryption = 'owe';
		} else {
			encryption = 'none';
		}
		if (wlan.defaults) {
			defaults = wlan.defaults.ssids?.[band_name]?.ssid ? wlan.defaults.ssids?.[band_name] : wlan.defaults.ssids?.all;
			country = wlan.defaults.country;
			num_global_macaddr = wlan.defaults.ssids?.[band_name]?.mac_count;
		}

		if (provision_country)
			country = provision_country;

		if (!country && band_name != '6g')
			country = 'CN';

		if (!country && band_name != '2g')
			defaults = null;

		let ssid = defaults?.ssid || (band_name == "2g" ? "ZeroWrt-2.4G" : band_name == "5g" ? "ZeroWrt-5G" : band_name == "6g" ? "ZeroWrt-6G" : "ZeroWrt");
		if (band_total[band_name] > 1) {
			band_seen[band_name] = (band_seen[band_name] ?? 0) + 1;
			ssid += "-" + band_seen[band_name];
		}

		if (length(info.radios) > 0)
			id += `\nset ${s}.radio='${radio.index}'`;

		print(`set ${s}=wifi-device
set ${s}.type='mac80211'
set ${s}.${id}
set ${s}.band='${band_name}'
set ${s}.channel='${channel}'
set ${s}.htmode='${htmode}'
set ${s}.country='${country || "CN"}'
set ${s}.num_global_macaddr='${num_global_macaddr || ''}'

set ${si}=wifi-iface
set ${si}.device='${name}'
set ${si}.network='lan'
set ${si}.mode='ap'
set ${si}.ssid='${ssid}'
set ${si}.encryption='${defaults?.encryption || encryption}'
set ${si}.key='${defaults?.key || ""}'
set ${si}.disabled='0'

`);
		config[name] = {};
		commit = true;
	}
}

if (commit)
	print("commit wireless\n");
