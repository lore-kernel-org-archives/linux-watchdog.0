Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.234.120.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798761281;
	b=NgDAQPS29kDRz97emup5rbh2EgBdbnBVc8tNao4NJOohzj2u5RKvjo6wrrYDnWfwhQby
	 S3UxGoYfSXKl1pkCvOw7QllwxGezUVVVVb/WSh96otQHvzNLHKO5ZSl8XRlbiWJr1HyBd
	 H8Ebns7KzZw4f+s+vLQNiTS+N+uJSocHKVJ2khM2ECizpO6JuWEyjCy/oVH9gqCNZkBGy
	 DQgt9i3q6G1UdzzGNJKHNWa4HcP4nn81u2TGCsba9pG+sq5xJKUr+Ylv04lO1/VTAflJX
	 AmmE0hondFIVME9SPhjBXrsjiQpeJ+F7GrY9ksGijRhFcj7/5L5LGc34zoqj+KwSfRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798761281;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ayo6/LnH4Mi2FTOhN+YViNMECJ1MO/SrHF6TCgAI2/Y=;
	b=08aNt9+MTppKT2Q5trTzSi1IwLR1hkTKGX04XOIN/m4lHbsCCCXJC0P1l0W9p6JW/i5Q
	 duwqOmt+dMjIN79fnhTRSgtcTHb7qJ5/O/ZbJo32IjzMjeS7TMcMihOuyPigZxd1QLimv
	 vJhoKiCxVuM0NXjMQWsPfUO0SpkPw7gXfc8/tZ7bl3rLRcoZ06YgE0dkrcasvxQWOYhQK
	 ywGjCmhpPrg0gSjn2fiT0Q6EueN6JL5aFJnBpI22/YmGRPfj2puhlB/2YTduL5PiuQImz
	 8JUp1zIiIy+UhieHtFN7ISR0Qbt5SES8LdJ7FMKVkcRFxGNr0Hw0OvTfZeSLiB9laXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=erikinkinen.fi;
	spf=pass smtp.mailfrom=erikinkinen.fi;
	arc=none smtp.remote-ip=172.234.120.78
Received: from mail.erikinkinen.fi (mail.erikinkinen.fi [172.234.120.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57099606A6A7;
	Thu, 31 Dec 2026 23:54:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57099606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=erikinkinen.fi
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=erikinkinen.fi
Received: from toolbx (91-152-59-168.elisa-laajakaista.fi [91.152.59.168])
	by mail.erikinkinen.fi (Postfix) with ESMTPSA id 78EF820224;
	Thu, 31 Dec 2026 23:54:33 +0000 (UTC)
From: Erik Inkinen <erik.inkinen@erikinkinen.fi>
To: Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Jiri Slaby <jirislaby@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Sean Wang <sean.wang@mediatek.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-serial@vger.kernel.org,
	linux-watchdog@vger.kernel.org
Subject: [PATCH 0/7] arm64: mediatek: Initial MT6877 and Volla Phone Quintus support
Date: Fri,  1 Jan 2027 01:54:18 +0200
Message-ID: <20261231-mt6877-initial-v1-0-f92ca163cf21@erikinkinen.fi>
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

Please consider this series for initial support for the MediaTek MT6877
and the Volla Phone Quintus (Algiz). It describes the Cortex-A55 and
Cortex-A78 cores, PSCI, GICv3, architected timer, watchdog and two
UARTs.

The board reserves 2 MiB for Arm Trusted Firmware. The Quintus enables
UART0 as serial0 and leaves UART1 disabled.

Booting the board requires the RAM banks and fixed reservations from
the stock bootloader (LK). The U-Boot revision in [1] preserves no-map
on these regions. Older builds that pass all reservations through the
FDT reservation table lose that property.

I checked the identification and cache registers on all eight CPUs.
CPUs 6 and 7 report part 0xd41 (Cortex-A78). The vendor tree lists
Cortex-A76 for those two CPUs. The A55s have 128 KiB of L2 each and
the A78s have 256 KiB each. All eight cores share a 2 MiB L3
in one DynamIQ cluster.

The series describes the CPU and DSU performance monitors. CPU and
cluster power-down remain disabled pending firmware verification.

The watchdog patches can be picked up separately. The connectivity
and GPU resets use different registers on MT6877. The driver maps
both lines and observes the GPU reset timing. The SoC description
also includes the watchdog pretimeout interrupt.

The board binding depends on the Volla vendor prefix introduced in
patch 1 of the MT6763 series [2]. This series adds the DARIA prefix
because the Volla Phone Quintus and the DARIA bond share the same ODM
design.

I tested the device tree on the Volla Phone Quintus using an earlier
build of my staging tree [3]. That tree also supports display, storage
and input.

The board DTB built with W=1 on next-20261229 with the prefix above and
passed schema validation.

Kind regards,
Erik Inkinen

[1] https://github.com/erikinkinen/u-boot/tree/55bbac9da30c3e050a78dee2fb62dbb81d0049e2
[2] https://lore.kernel.org/r/20261231-mt6763-initial-v1-0-5511d03af302@erikinkinen.fi/
[3] https://github.com/erikinkinen/linux/tree/b4b37d625975ff8d8d04888a45dfd29c3c993685

Erik Inkinen (7):
  dt-bindings: vendor-prefixes: Add DARIA
  dt-bindings: arm: mediatek: Add Volla Phone Quintus
  dt-bindings: serial: mediatek: Add MT6877 UART
  dt-bindings: watchdog: mediatek: Add MT6877 watchdog
  watchdog: mediatek: Add MT6877 support
  arm64: dts: mediatek: Add initial MT6877 support
  arm64: dts: mediatek: Add Volla Phone Quintus

 .../devicetree/bindings/arm/mediatek.yaml     |   4 +
 .../bindings/serial/mediatek,uart.yaml        |   1 +
 .../devicetree/bindings/vendor-prefixes.yaml  |   2 +
 .../bindings/watchdog/mediatek,mtk-wdt.yaml   |   1 +
 arch/arm64/boot/dts/mediatek/Makefile         |   1 +
 .../boot/dts/mediatek/mt6877-volla-algiz.dts  |  37 ++
 arch/arm64/boot/dts/mediatek/mt6877.dtsi      | 423 ++++++++++++++++++
 drivers/watchdog/mtk_wdt.c                    |  73 ++-
 .../dt-bindings/reset/mediatek,mt6877-wdt.h   |   9 +
 9 files changed, 530 insertions(+), 21 deletions(-)
 create mode 100644 arch/arm64/boot/dts/mediatek/mt6877-volla-algiz.dts
 create mode 100644 arch/arm64/boot/dts/mediatek/mt6877.dtsi
 create mode 100644 include/dt-bindings/reset/mediatek,mt6877-wdt.h


base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
prerequisite-patch-id: e20e502c77977f3c60685053fa604d10b64ddde0
