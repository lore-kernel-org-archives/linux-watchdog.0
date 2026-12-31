Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.234.120.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798761363;
	b=n0MP+J3j1nONhAtLEF2ashCyctv4Kg1qplbr2gm22vt5BLzhD4VaHMBfKD7qpU4SWgvB
	 Q59+72hmiF0BnL3tk+4sifKeaoPbW74pKSLf/RT+WUP5urdszLwQkxqdAc6NOdecTkddL
	 Tym3SQHHXPVTJZ4jl4dGSPDyV7+3SpHNNCUWSHQTNFdKGiQbVg76096VHAhgBXoEkmzOc
	 nSzJsKt4UT66cZZLSCEjIG6sTFGV7IP2f39/4I/geyFoRUt9aAMk6Ixwvua4iOXr8JhW4
	 vj+IPxG6K0ebZEehfyY44tRhvExy8pMFrW324TN27w4oMBmwrOTIRnaj8qpGK9aC+ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798761363;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=n+c0j0gjyifgo0tuyLnohHWNhwER819ftON9XKDIgB0=;
	b=wHfmoWisPjOMjB0omPxGLYJqpj3ZAq16muP4iAdVOCFfot/usGGfZseXI/Erg04LJmzN
	 PP1wFK6J74btIBdFP6de5Wp/hOb7d+iq5AlJFTADQmfOcrONrnbfeP+F+zjvECDz3nwjF
	 mAxXPp+vMqQ1bCRT3vTjPuNaJS2CQdM1rvBlz23An4RN3QMNQ92htVlNa8FgVVqEWHSfK
	 3oHqCTlzG5lIDobIXnOcQofPKLp1a4P/xzBUDKC81v/KjxLsulz7f6X6BczBY9ESixel6
	 tFikdjqeP2XuDRy4Ee1ijIVssGdmij7GFivey+5fN6fvBuImExr9T//ypc9BDAv0O4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=erikinkinen.fi;
	spf=pass smtp.mailfrom=erikinkinen.fi;
	arc=none smtp.remote-ip=172.234.120.78
Received: from mail.erikinkinen.fi (mail.erikinkinen.fi [172.234.120.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0D4260A2605;
	Thu, 31 Dec 2026 23:55:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0D4260A2605
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=erikinkinen.fi
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=erikinkinen.fi
Received: from toolbx (91-152-59-168.elisa-laajakaista.fi [91.152.59.168])
	by mail.erikinkinen.fi (Postfix) with ESMTPSA id A46B020227;
	Thu, 31 Dec 2026 23:55:57 +0000 (UTC)
From: Erik Inkinen <erik.inkinen@erikinkinen.fi>
To: Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Igor Belwon <igor.belwon@mentallysanemainliners.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Sean Wang <sean.wang@mediatek.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-serial@vger.kernel.org,
	linux-watchdog@vger.kernel.org
Subject: [PATCH 0/6] arm64: mediatek: Initial MT6878 and Volla Phone Plinius support
Date: Fri,  1 Jan 2027 01:55:43 +0200
Message-ID: <20261231-mt6878-initial-v1-0-6f23e4566dd1@erikinkinen.fi>
X-Mailer: git-send-email 2.98.0
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Dear Maintainers,

Please consider this series for initial support for the MediaTek MT6878
and the Volla Phone Plinius (Ansuz). It describes the CPU topology,
PSCI, GICv3, architected timer, watchdog and three UARTs.

The CPU types and addresses follow the MIDR and MPIDR values read on the
Plinius. The first four CPUs are Cortex-A55s and the other four are
Cortex-A78s. The Plinius enables UART0 as serial0 and leaves UART1
and UART2 disabled.

The board reserves 2 MiB for Arm Trusted Firmware. Booting this DTB
requires a bootloader that passes the RAM banks and fixed firmware
reservations to Linux. The U-Boot revision in [1] imports these from
the stock bootloader (LK) and preserves no-map. Direct BL33 entry
bypasses LK and requires a separate, complete reservation map.

I read the cache registers on each CPU. The A55s have 64 KiB of L2
each and the A78s have 256 KiB each. All eight cores share a 2 MiB L3
in one DynamIQ cluster.
On the staging kernel, Linux registered the two CPU PMUs and the DSU
PMU, and the idle counters recorded CPU power-down on both CPU types.

Patches 3 and 4 can go through the watchdog tree. They add watchdog
timeout and system restart support. On MT6878, the system power manager
controls reset for the connectivity power domain. The individual radios
have separate reset controls within that domain. I could not verify any
subsystem reset assignments in the Top Reset Generation Unit (TOPRGU),
so the watchdog node omits #reset-cells.

The board binding depends on the Volla and Gigaset vendor prefixes
introduced in patches 1 and 2 of the MT6763 series [2].

I tested the device tree on the Volla Phone Plinius using an earlier
build of my staging tree [3]. That tree also supports display, storage
and input.

The board DTB built with W=1 on next-20261229 with the prerequisites
above and passed schema validation.

Kind regards,
Erik Inkinen

[1] https://github.com/erikinkinen/u-boot/tree/55bbac9da30c3e050a78dee2fb62dbb81d0049e2
[2] https://lore.kernel.org/r/20261231-mt6763-initial-v1-0-5511d03af302@erikinkinen.fi/
[3] https://github.com/erikinkinen/linux/tree/b4b37d625975ff8d8d04888a45dfd29c3c993685

Erik Inkinen (5):
  dt-bindings: arm: mediatek: Add Volla Phone Plinius
  dt-bindings: serial: mediatek: Add MT6878 UART
  dt-bindings: watchdog: mediatek: Add MT6878 watchdog
  watchdog: mediatek: Add MT6878 support
  arm64: dts: mediatek: Add Volla Phone Plinius

Igor Belwon (1):
  arm64: dts: mediatek: Add initial MT6878 support

 .../devicetree/bindings/arm/mediatek.yaml     |   4 +
 .../bindings/serial/mediatek,uart.yaml        |   1 +
 .../bindings/watchdog/mediatek,mtk-wdt.yaml   |   1 +
 arch/arm64/boot/dts/mediatek/Makefile         |   1 +
 .../boot/dts/mediatek/mt6878-volla-ansuz.dts  |  37 ++
 arch/arm64/boot/dts/mediatek/mt6878.dtsi      | 452 ++++++++++++++++++
 drivers/watchdog/mtk_wdt.c                    |   1 +
 7 files changed, 497 insertions(+)
 create mode 100644 arch/arm64/boot/dts/mediatek/mt6878-volla-ansuz.dts
 create mode 100644 arch/arm64/boot/dts/mediatek/mt6878.dtsi


base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
prerequisite-patch-id: e20e502c77977f3c60685053fa604d10b64ddde0
prerequisite-patch-id: 5c5f77adbf428ab1d7f7d3ed4c6b37aadff03562
