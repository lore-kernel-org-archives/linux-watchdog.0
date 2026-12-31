Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.234.120.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798761199;
	b=X7v3tJKBBnaW63G8toQvSMmj2TVGUz+P7zOTUYsd2/m+PQdehLTPkQMFpjAmnSMCGxdZ
	 ahiDyBTgL3Jvh+a/GA+R8ByiWAcpjZeClQTrJzQR3BwqtEoXL+eTPtvstAEVtFkezMIlh
	 BOLbCK3Iq7IMVgWEBSJ1ygwXmhTJt5FDyfRFMOhrSegdQiuxU7420npV1XI6kjJGOi31I
	 Er/rqAO4CelWuCpafER7Fam2H7Y2YUdCzDHiu9cea/stNqim/iQyD0lQtrxaC1WOCX0CR
	 3WlKrZ3gtiK0YIEtPccnEDlnYuf7erJeQJVtFyZAMyep1eyPuh2dNhfj6AIAoP6XAtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798761199;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Qcisdbvz0C1sLZ2/0XOQmycCfByeCdEqyu6YYmVFJ18=;
	b=BwR+4dGeHU43EAc0JouYeO9HZL41CbOGUHRk2e1bGAdyzwRGLI6DrKKgv7uaim5ILuAc
	 nWI3zvtMb8mMugKWba4LKpZMThI6ZIl6l5MdX5psRqJweVuDPHpgAsnUsfD+qQWPGcZwp
	 dM3dFa1JPxD5ZRc9MxxKwtQ1SUnth9kUmYtzivZ5vMZaqt0COs4t+nJLYZFg9fvktEl1Q
	 kaYfGZg/iVc5+5EoPAQyGt05/dbYC+ThBOJPYn1ZvvAWatrnmBO/Pe8M1YAcESjHbuABW
	 itbQGW/eTdVpyzFDlzXIONHasSvHCTgBlV5mmwxtYgukdAdMntIsOJ1f16l/dZqk+nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=erikinkinen.fi;
	spf=pass smtp.mailfrom=erikinkinen.fi;
	arc=none smtp.remote-ip=172.234.120.78
Received: from mail.erikinkinen.fi (mail.erikinkinen.fi [172.234.120.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85C4D606A697;
	Thu, 31 Dec 2026 23:53:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85C4D606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=erikinkinen.fi
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=erikinkinen.fi
Received: from toolbx (91-152-59-168.elisa-laajakaista.fi [91.152.59.168])
	by mail.erikinkinen.fi (Postfix) with ESMTPSA id DB6D120224;
	Thu, 31 Dec 2026 23:53:16 +0000 (UTC)
From: Erik Inkinen <erik.inkinen@erikinkinen.fi>
To: Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Arseniy Velikanov <me@adomerle.pw>,
	Conor Dooley <conor+dt@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Jiri Slaby <jirislaby@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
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
Subject: [PATCH 0/8] arm64: mediatek: Initial MT6789 and MT8781 support
Date: Fri,  1 Jan 2027 01:53:00 +0200
Message-ID: <20261231-mt6789-initial-v1-0-285a59087049@erikinkinen.fi>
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

Please consider this series for the MediaTek MT6789 and its MT8781
tablet variant. It adds the Volla Phone X23 (Vidofnir) and Volla Tablet
(Mimir).

Both boards share the CPU topology, PSCI interface, interrupt
controller, timers, watchdog and UARTs. Each board reserves 2 MiB for
Arm Trusted Firmware. Both enable UART0 as serial0 and leave UART1
disabled.

Booting either board requires the RAM banks and fixed reservations
from the stock bootloader (LK). The U-Boot revision in [1] preserves
no-map on these regions.

I read the cache registers on all eight CPUs on both devices. The
readings agree on private L2 caches of 128 KiB per Cortex-A55 and
256 KiB per Cortex-A76. All eight cores share a 1 MiB L3 in one
DynamIQ cluster.

The CPU and cluster idle states need platform firmware initialization
and remain disabled. The Cortex-A55 and Cortex-A76 PMUs share PPI 7
with separate interrupt partitions for each CPU type.

The watchdog patches can be picked up separately. They expose the
connectivity MCU reset at bit 12 of WDT_SWSYSRST. The vendor drivers
for both devices use this bit. On the Volla Phone X23, I tested the
reset callbacks in a temporary module with the connectivity domain
powered off. The reset was initially asserted. Releasing it and
asserting it again changed only bit 12 and restored the original
register value.

The board bindings depend on the Volla and Gigaset vendor prefixes
introduced in patches 1 and 2 of the MT6763 series [2].

I tested the device trees on the Volla Phone X23 and Volla Tablet
using an earlier build of my staging tree [3]. That tree also supports
storage, display and input on both devices.

The series is based on next-20261229. The board DTBs built with W=1 and
passed schema validation. The watchdog driver also compiled for arm64.

Kind regards,
Erik Inkinen

[1] https://github.com/erikinkinen/u-boot/tree/55bbac9da30c3e050a78dee2fb62dbb81d0049e2
[2] https://lore.kernel.org/r/20261231-mt6763-initial-v1-0-5511d03af302@erikinkinen.fi/
[3] https://github.com/erikinkinen/linux/tree/b4b37d625975ff8d8d04888a45dfd29c3c993685

Arseniy Velikanov (1):
  arm64: dts: mediatek: Add initial MT6789 support

Erik Inkinen (7):
  dt-bindings: arm: mediatek: Add Volla Phone X23 and Tablet
  dt-bindings: serial: mediatek: Add MT6789 UART
  dt-bindings: timer: mediatek: Add MT6789 system timer
  dt-bindings: watchdog: mediatek: Add MT6789 watchdog
  watchdog: mediatek: Add MT6789 support
  arm64: dts: mediatek: Add Volla Phone X23
  arm64: dts: mediatek: Add Volla Tablet

 .../devicetree/bindings/arm/mediatek.yaml     |   8 +
 .../bindings/serial/mediatek,uart.yaml        |   1 +
 .../bindings/timer/mediatek,timer.yaml        |   1 +
 .../bindings/watchdog/mediatek,mtk-wdt.yaml   |   1 +
 arch/arm64/boot/dts/mediatek/Makefile         |   2 +
 .../dts/mediatek/mt6789-volla-vidofnir.dts    |  37 ++
 arch/arm64/boot/dts/mediatek/mt6789.dtsi      | 434 ++++++++++++++++++
 .../boot/dts/mediatek/mt8781-volla-mimir.dts  |  37 ++
 drivers/watchdog/mtk_wdt.c                    |  11 +
 .../dt-bindings/reset/mediatek,mt6789-wdt.h   |   8 +
 10 files changed, 540 insertions(+)
 create mode 100644 arch/arm64/boot/dts/mediatek/mt6789-volla-vidofnir.dts
 create mode 100644 arch/arm64/boot/dts/mediatek/mt6789.dtsi
 create mode 100644 arch/arm64/boot/dts/mediatek/mt8781-volla-mimir.dts
 create mode 100644 include/dt-bindings/reset/mediatek,mt6789-wdt.h


base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
prerequisite-patch-id: e20e502c77977f3c60685053fa604d10b64ddde0
prerequisite-patch-id: 5c5f77adbf428ab1d7f7d3ed4c6b37aadff03562
