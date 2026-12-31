Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.234.120.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798760774;
	b=muwkOJF51deMHW9t506iE2mu57ea7/4F3Len+ZZQ96IITjt6hAfIT3IQ3meyBiLvIEKN
	 hOigH8sx4jB1tdn5zNz+rrU8oCm1Bwb18jHvq50oqMP1rqWme/ojeBQJT30KnV0y6Nw4s
	 qBEqvVEr/JWKq1tDWSo+dlXcwvQW0t/Rm8/8OBUmRXWAbpUUbcaqepUEXuui1DTifTuZ1
	 6eLWAoU30GPXY5K9Td4vNwO6Tb+Z6mEIft3G4lwbKao8UbO5A6nc+QIOuGn3H4xcqblWq
	 ITJdUE49p182aXUtyTI7knR4XuHeucmWk0CDK0+c7lqEguQupBDeFPnh1wo4x4A8pUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798760774;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uvxZQcGmi59+Cu3IAz2Lk81QcodjZwGoeltcYATBjdA=;
	b=OK51Ih3ZiCNVY8BUIrFmb2w4X6H2Rludf8pGmJsW0mRl27NjtKWzWcxzx6ZJk0lYHSQj
	 i2mH1XAX6O3zoNqv9Xa1XV33dxVbMJjUoCMiAhbhZH3o5G1ERfLD7KJGeZxRypJQkKkfH
	 kug0vUYxNdwCtuYUq20CUPFDL1MXN5BK2tmxnVsq5BdGTtaRm+9GmoG6RUINSW0Hzf7/0
	 IHkyox774D/Gnulsb+v0n5gMkcmBiBb0HcatH2BvqIMZGp9Q4NKUjFXWsbFe1Zou3KYqw
	 JvKK8yxWFAU/SIgkSbsalMSFjr6UCg6CBycZaIJKryYhhKeGoIjdRGgMQP1A7CSPRKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=erikinkinen.fi;
	spf=pass smtp.mailfrom=erikinkinen.fi;
	arc=none smtp.remote-ip=172.234.120.78
Received: from mail.erikinkinen.fi (mail.erikinkinen.fi [172.234.120.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1934606A687;
	Thu, 31 Dec 2026 23:46:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1934606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=erikinkinen.fi
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=erikinkinen.fi
Received: from toolbx (91-152-59-168.elisa-laajakaista.fi [91.152.59.168])
	by mail.erikinkinen.fi (Postfix) with ESMTPSA id B721C2005C;
	Thu, 31 Dec 2026 23:46:11 +0000 (UTC)
From: Erik Inkinen <erik.inkinen@erikinkinen.fi>
To: Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Conor Dooley <conor+dt@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Jiri Slaby <jirislaby@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Radu Rendec <radu@rendec.net>,
	Rob Herring <robh@kernel.org>,
	Sean Wang <sean.wang@mediatek.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-serial@vger.kernel.org,
	linux-watchdog@vger.kernel.org
Subject: [PATCH 00/10] arm64: mediatek: Initial MT6763 and Volla Phone support
Date: Fri,  1 Jan 2027 01:45:52 +0200
Message-ID: <20261231-mt6763-initial-v1-0-5511d03af302@erikinkinen.fi>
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

Please consider this series for initial support for the MediaTek MT6763,
the Volla Phone (Yggdrasil) and the Volla Phone X (Yggdrasil X). The two
phones use the MT6763V. Each board reserves 256 KiB for Arm Trusted
Firmware.

Both boards require a bootloader that passes the RAM size and fixed
firmware reservations to Linux. The U-Boot revision in [1] imports
these from the stock bootloader (LK) and preserves no-map. Older
builds that supply only the RAM size can leave firmware memory
available for allocation.

The SoC description includes both Cortex-A53 clusters. On the original
Volla Phone, the first four CPUs came online with PSCI, but CPU_ON
stalled when starting the second cluster. The stock firmware needs an
additional cluster power-up operation. The Volla Phone X uses a different
firmware call for this operation. Both board descriptions initially
expose only the first cluster. Feedback on this restriction would be
particularly welcome.

Roman Vivchar reported related PSCI limitations on MT6768 [2]. SMP
startup worked there, but entering CPU idle caused RCU stalls and taking
a CPU offline required an additional SiP call to power down the core.

The first two patches register the Volla and Gigaset vendor prefixes
used by several boards. The watchdog binding can go through the
watchdog tree. The MT6768 fallback lets the existing driver handle
all twelve subsystem resets on MT6763.

I tested both device trees on hardware using an earlier build of my
staging tree [3]. Both phones boot from eMMC with working displays,
touchscreens and USB networking. The staging kernel uses additional
firmware calls to bring all eight CPUs online. With the new CPU
description on the original phone, Linux reported a separate 512 KiB
L2 cache for each cluster. I also verified PMU overflow interrupts on
all eight CPUs.

On the original Volla Phone, I also tested dual-SIM operation, LTE data,
Wi-Fi, Bluetooth audio and both front and rear cameras. Incoming GSM
and VoLTE calls woke the phone from deep suspend, with two-way audio
after resume. The additional firmware calls and peripheral drivers are
outside the scope of this initial series.

The series is based on next-20261229. The board DTBs built with W=1 and
passed schema validation. The watchdog driver also compiled for arm64.

Kind regards,
Erik Inkinen

[1] https://github.com/erikinkinen/u-boot/tree/55bbac9da30c3e050a78dee2fb62dbb81d0049e2
[2] https://lore.kernel.org/r/cYCBxSlTrFfWzcZbGL7udkazT7XVAFfrM9xsBODQtOCEVYrRZGiiw0JD3xyFZUITQv3HQaYD9E4NjdkUaioJzF6rWm-Rxm47x_pCaaNGcy4=@protonmail.com/
[3] https://github.com/erikinkinen/linux/tree/b4b37d625975ff8d8d04888a45dfd29c3c993685

Erik Inkinen (10):
  dt-bindings: vendor-prefixes: Add Volla Systeme GmbH
  dt-bindings: vendor-prefixes: Add Gigaset
  dt-bindings: arm: mediatek: Add Volla Phone and Phone X
  dt-bindings: interrupt-controller: mediatek: Add MT6763 SYSIRQ
  dt-bindings: serial: mediatek: Add MT6763 UART
  dt-bindings: timer: mediatek: Add MT6763 system timer
  dt-bindings: watchdog: mediatek: Add MT6763 watchdog
  arm64: dts: mediatek: Add initial MT6763 support
  arm64: dts: mediatek: Add Volla Phone
  arm64: dts: mediatek: Add Volla Phone X

 .../devicetree/bindings/arm/mediatek.yaml     |   8 +
 .../mediatek,mt6577-sysirq.yaml               |   5 +-
 .../bindings/serial/mediatek,uart.yaml        |   1 +
 .../bindings/timer/mediatek,timer.yaml        |   1 +
 .../devicetree/bindings/vendor-prefixes.yaml  |   4 +
 .../bindings/watchdog/mediatek,mtk-wdt.yaml   |   3 +
 arch/arm64/boot/dts/mediatek/Makefile         |   2 +
 .../dts/mediatek/mt6763-volla-yggdrasil.dts   |  48 +++
 .../dts/mediatek/mt6763-volla-yggdrasilx.dts  |  48 +++
 arch/arm64/boot/dts/mediatek/mt6763.dtsi      | 300 ++++++++++++++++++
 10 files changed, 419 insertions(+), 1 deletion(-)
 create mode 100644 arch/arm64/boot/dts/mediatek/mt6763-volla-yggdrasil.dts
 create mode 100644 arch/arm64/boot/dts/mediatek/mt6763-volla-yggdrasilx.dts
 create mode 100644 arch/arm64/boot/dts/mediatek/mt6763.dtsi


base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
