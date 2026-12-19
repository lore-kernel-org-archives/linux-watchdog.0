Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797640818;
	b=mAE63t369NpQGA9rubpPf5fie9aaUPDq/mSF0nzsc774kiJaNPHiyhDiWs6J7CiFFV8t
	 HBeai8CHPLuANysIWlTsILnJpycMfMmPGLnxEdIj5HTkouf0V6VqBM10BK8yPvXpJvCFw
	 wz9JLeXQxv0Sjv3kqvro1g7Q5quNr+5HYHDwCYIlhtwbQgU6ITIGKgdAYru5Ro/C21pFy
	 bnUDKTK1Bq5D+NpArAHTbxd/Su5mcrtaMtWZe59CGRMWTkQ2iXnqsUsIzAXdjloZCk1gX
	 wWaV0FPni9VrRXp1gmeuTUziUvZGyGk4l7i7hMyXRNN5CnGpWjUUKxXQRK/T8JBxVlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797640818;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=IPOS2HacaHOuRATuBk1wpO4kkgQ7P2km9WikTx85R8c=;
	b=n2KgTSVc1vqco8XVdGkoN0+ysmnbfJZJinHkwcdRjYFnExzsPnzRmtwK4FRFKhGmS4Ue
	 keDRpHquoNbtJtetP11Bj5UWvxb/tqH/47AjUU+iyIWfsTYdKs16eUWKqhxTueC2z5Akm
	 8PdN0x2JkQoJqe9cZfTgqZJZzCb69KCTSe9aUDRQKz8HXd6ksbWYYlPTSk+8WvCGe4AQD
	 wEQ5WXaRs0P6o43csLgXboypkaVaaAhTzPWdosrPZBlBzAVLIgnmoks5C4RtSRY9L7nO6
	 HntmjqceXIbzqnIOC7FRXVHlYS+U0atg0LUghlSOF2LbXLrGFbN6glWleJpw1OLcESw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=MrlIn597;
	arc=none smtp.remote-ip=35.89.44.35
Received: from omta36.uswest2.a.cloudfilter.net (omta36.uswest2.a.cloudfilter.net [35.89.44.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C90F8606A32E
	for <linux-watchdog@vger.kernel.org>; Sat, 19 Dec 2026 00:40:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C90F8606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=MrlIn597
Received: from eig-obgw-6005b.ext.cloudfilter.net ([10.0.30.162])
	by cmsmtp with ESMTPS
	id edGvxPBHiX1kweiUjxKt52; Sat, 19 Dec 2026 00:40:17 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id eiUixNuYOI1BWeiUjxbS6h; Sat, 19 Dec 2026 00:40:17 +0000
X-Authority-Analysis: v=2.4 cv=a8Yw9VSF c=1 sm=1 tr=0 ts=6b25d271
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=tMbimApMe2a-YZgqEVMA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=IPOS2HacaHOuRATuBk1wpO4kkgQ7P2km9WikTx85R8c=; b=MrlIn597OpEdWrqmFaCksKgQ+c
	hwkxVSRubk6K9sLwDApEhwoAGl6WALDTN7fi/7iaUBaZmf9yOym+NHpxRIg2ZUKCzeBfcKJ1+OSSM
	LGRutE0szK0Mpu3s0S+4g1jQo68zsmD4FUCuCddlQa26PrF9pDbpBCoYGu3tlUBuZIVXE1Ic1nZdM
	RkWyVSMUoWj2EX8+04TsRWUAv8PCdtJrOz2rGvpN9kk2gJTRWdAY7cm5Vq1nl2HEP4cd9dNx1GyfC
	yXGKtmDphqxlwltF2lXQTVaudYAGX0KkuqQMqAxN4CG1jFzHg3Q7LmeWqGrt0uh2VWPXne04HNHim
	x3LayZoA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:53952 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xeiUi-000000047hl-1x5q;
	Sat, 19 Dec 2026 06:10:16 +0530
From: Guenter Roeck <linux@roeck-us.net>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-watchdog@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL] watchdog updates for v7.5-rc1
Date: Fri, 18 Dec 2026 16:40:13 -0800
Message-ID: <20261219004015.4016037-1-linux@roeck-us.net>
X-Mailer: git-send-email 2.45.2
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xeiUi-000000047hl-1x5q
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:53952
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 6
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfDLjV3vfpLQfB1tnrc5Ddi4RSdSQ/ScDVO6m9RPz77nkefunA2u7OV4Ges1w884Zwt0ryP8b5PaKMb/5F67pmh7Auqq3vUsW4Vptwz2btrfqqD4oVOc9
 rltjq0eAY/vAa4/Mn+Uo8eYroYEdgF5ok9kn/4Yw41CkyXpFiisgsbnbtqDXNGdNHiSvBDnca2yC7X2jvb1mP3Win6S2z0cf9iiZTbcVX2HhAcOYYooE/Lgu

Hi Linus,

Please pull watchdog updates for Linux v7.5-rc1 from signed tag:

    git://git.kernel.org/pub/scm/linux/kernel/git/groeck/linux-staging.git watchdog-for-v7.5-rc1

Thanks,
Guenter
------

The following changes since commit 1e8695a6f621a287927d96c57d7a3d5677c7138b:

  watchdog: booke_wdt: wait for the other CPUs to update the watchdog (2026-12-13 19:23:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/groeck/linux-staging.git tags/watchdog-for-v7.5-rc1

for you to fetch changes up to 679a863b3e2f20e25e510d628fc27b610d618517:

  watchdog: booke_wdt: drop stale header line, load message and alias (2026-12-13 19:23:52 -0800)

----------------------------------------------------------------
Watchdog changes for v7.5-rc1

Summary of watchdog subsystem updates for the v7.5 merge window:

* Core & pretimeout:

  - Protect pretimeout governor access with RCU and call nmi_panic() from
    pretimeout_panic() when invoked from NMI context.

* New driver & driver migration:

  - Add arm_twd_wdt driver for ARM11/Cortex-A5/Cortex-A9 MPCore TWD
    watchdogs.

  - Convert MIPS Alchemy MTX-1 to gpio_wdt (adding software-node and
    hw-min-interval-ms support) and remove the obsolete mtx-1_wdt driver.

* Driver fixes & enhancements:

  - ath79_wdt: convert to the watchdog core, depend on OF, allow COMPILE_TEST.

  - booke_wdt: convert timeouts via time base frequency, report
    WDIOF_CARDRESET, detect running boot watchdogs, and drop stale metadata.

  - octeon-wdt: serialize per-CPU countdown/IRQ state with raw spinlocks
    and add panic_on_timeout module parameter.

  - stm32_iwdg: probe hardware version, detect running watchdogs on older
    revisions, and support ICR-based pretimeout ack on IWDG v4.0.

  - gpio_wdt: keep GPIO level when taking over a running watchdog with
    hw-min-interval-ms, and add reset-from-wdt-gpios bootstatus support.

  - orion_wdt, sunxi_wdt: stop/restart watchdog across system suspend;
    orion_wdt also switches to device_get_match_data() and devm APIs.

  - qcom-wdt: trigger watchdog bite on panic at priority 255 on IPQ SoCs.

  - bcm7038_wdt: add restart callback; max63xx_wdt: add wdi-gpios support;
    da9062_wdt: add dlg,wdt-sd support; sp5100_tco: HP t630 DMI quirk.

  - New SoC/ACPI support in s3c2410_wdt (Exynos8855), mtk_wdt (MT6768,
    MT6797, MT6833, MT6895, MT7629 resets, MT8163), and intel_oc_wdt
    (INTC109C); minor cleanups in bcm2835_wdt, rzv2h_wdt, and sp805_wdt.

* Device tree bindings & files outside drivers/watchdog/:

  - DT binding additions for Allwinner, Apple, ARM TWD, GPIO, Loongson-7A,
    Maxim max63xx, MediaTek, Qualcomm, Samsung, and STM32 IWDG watchdogs.

  - arch/mips/alchemy/ (board-mtx1.c, mtx1_defconfig): acked by the MIPS
    maintainer for the MTX-1 migration from mtx-1_wdt to gpio_wdt.

  - include/dt-bindings/reset/: MediaTek TOPRGU reset ID headers acked by
    DT maintainers alongside the MediaTek watchdog bindings.

  - MAINTAINERS: add ARM TWD entry and list watchdog subsystem branches.

----------------------------------------------------------------
Adam Banko (1):
      watchdog: sp5100_tco: Enable the timer on HP t630 Thin Client

Alexander Letuchiy (2):
      dt-bindings: watchdog: mediatek,mtk-wdt: Add compatible for MT6895
      watchdog: mediatek: Add support for MT6895

Alim Akhtar (2):
      dt-bindings: watchdog: Add Exynos8855 watchdog compatible string
      watchdog: s3c2410_wdt: Add support for Exynos8855 SoC

Andrej Picej (1):
      watchdog: da9062: Add support for dlg,wdt-sd property

Antonio Borneo (2):
      watchdog: stm32_iwdg: add pretimeout support for iwdg v4.0
      dt-bindings: watchdog: st,stm32-iwdg: add access-controllers property

Artem Novak (1):
      watchdog: bcm2835: add newline to dev_info message

Bartosz Golaszewski (1):
      dt-bindings: watchdog: qcom-wdt: document the Seca watchdog

Ben Grisdale (2):
      dt-bindings: watchdog: mediatek,mtk-wdt: Add MT8163
      watchdog: mediatek: Add support for MT8163 TOPRGU/WDT

Carl Smith (1):
      watchdog: octeon-wdt: Add a panic_on_timeout parameter

Chuanhong Guo (2):
      dt-bindings: reset: mediatek: add MT7629 TOPRGU reset indices
      watchdog: mediatek: add MT7629 reset controller support

Clément Le Goffic (2):
      watchdog: stm32_iwdg: get hardware version during probe
      watchdog: stm32_iwdg: detect whether the watchdog is running

Ethan Nelson-Moore (1):
      watchdog: sp805_wdt: remove redundant GPLv2 license header

Fil Dunsky (1):
      watchdog: Add ARM TWD (MPCore private) watchdog driver

Florian Fainelli (5):
      watchdog: gpio: Allow devices described by software nodes
      dt-bindings: watchdog: gpio: Describe minimum heartbeat intervals
      watchdog: gpio: Support watchdogs with a minimum heartbeat interval
      MIPS: Alchemy: Use the GPIO watchdog driver on MTX-1
      watchdog: Remove the MTX-1 watchdog driver

Guenter Roeck (1):
      MAINTAINERS: List branches associated with the watchdog subsystem

Igor Velkov (1):
      watchdog: orion_wdt: stop the watchdog during system suspend

Kathiravan Thirumoorthy (1):
      watchdog: qcom: Trigger the watchdog bite on panic for IPQ SoCs

Komal Bajaj (1):
      dt-bindings: watchdog: qcom-wdt: Document SM8750 watchdog

Lad Prabhakar (1):
      watchdog: rzv2h: Drop WDTRCR_RSTIRQS define

Lee Jones (1):
      watchdog: octeon-wdt: Serialise countdown and IRQ state with per-CPU raw spinlock

Linus Walleij (2):
      watchdog: bcm7038: Add a restart callback
      dt-bindings: watchdog: arm,twd-wdt: Allow power domains

Mayank Rungta (2):
      watchdog: pretimeout: Protect governor access with RCU for NMI safety
      watchdog: pretimeout_panic: Use nmi_panic() when invoked from NMI context

Muzaffer Kadir (1):
      dt-bindings: watchdog: qcom-wdt: Document MSM8952 watchdog

Neil Armstrong (1):
      dt-bindings: watchdog: qcom-wdt: Document SM8650 watchdog

Nguyen Minh Tien (1):
      dt-bindings: watchdog: sunxi: add Allwinner A733 compatible string

Pablo Mazzini (1):
      dt-bindings: watchdog: sun4i-a10-wdt: add Allwinner B288

Pali Rohár (2):
      dt-bindings: watchdog: maxim,max63xx: Add wdi-gpios
      watchdog: max63xx_wdt: Add support for specifying WDI logic via GPIO

Roman Vivchar (4):
      dt-bindings: watchdog: mediatek,mtk-wdt: fix mt6797 compatible
      watchdog: mediatek: add mt6797 support
      dt-bindings: watchdog: mediatek,mtk-wdt: add mt6768
      watchdog: mediatek: add mt6768

Rong Zhang (1):
      dt-bindings: watchdog: loongson,ls1x-wdt: Add compatible for Loongson-7A

Rosen Penev (8):
      watchdog: ath79_wdt: depend on OF and allow COMPILE_TEST
      watchdog: ath79_wdt: convert to the watchdog core
      watchdog: orion: Use device_get_match_data()
      watchdog: orion: Use devm APIs for clock and watchdog management
      watchdog: booke_wdt: report resets forced by the watchdog
      watchdog: booke_wdt: convert the timeout with the time base frequency
      watchdog: booke_wdt: tell the watchdog core about a running watchdog
      watchdog: booke_wdt: drop stale header line, load message and alias

Rui Cao (2):
      dt-bindings: watchdog: mediatek,mtk-wdt: Add MT6833
      watchdog: mediatek: Add MT6833

Steffen Trumtrar (2):
      dt-bindings: watchdog: add reset-from-wdt-gpios binding
      watchdog: gpio: add reset-from-wdt support

Sven Ulland (1):
      watchdog: gpio: Keep GPIO level when taking over a running watchdog

Vítor Hugo Silva (1):
      watchdog: intel_oc_wdt: Add INTC109C ACPI ID

Yang Siyuan (1):
      watchdog: sunxi_wdt: stop the watchdog across system suspend

Yureka Lilian (2):
      dt-bindings: watchdog: apple,wdt: Add t6041 compatible
      dt-bindings: watchdog: apple,wdt: Add t8142 compatible

 .../bindings/watchdog/allwinner,sun4i-a10-wdt.yaml |   4 +
 .../devicetree/bindings/watchdog/apple,wdt.yaml    |   2 +
 .../devicetree/bindings/watchdog/arm,twd-wdt.yaml  |   3 +
 .../bindings/watchdog/linux,wdt-gpio.yaml          |  16 +-
 .../bindings/watchdog/loongson,ls1x-wdt.yaml       |  13 +-
 .../bindings/watchdog/maxim,max63xx.yaml           |   6 +
 .../bindings/watchdog/mediatek,mtk-wdt.yaml        |  10 +-
 .../devicetree/bindings/watchdog/qcom-wdt.yaml     |   4 +
 .../devicetree/bindings/watchdog/samsung-wdt.yaml  |   6 +-
 .../bindings/watchdog/st,stm32-iwdg.yaml           |   3 +
 MAINTAINERS                                        |   9 +-
 arch/mips/alchemy/board-mtx1.c                     |   8 +-
 arch/mips/configs/mtx1_defconfig                   |   2 +-
 drivers/watchdog/Kconfig                           |  45 +-
 drivers/watchdog/Makefile                          |   2 +-
 drivers/watchdog/arm_twd_wdt.c                     | 692 +++++++++++++++++++++
 drivers/watchdog/ath79_wdt.c                       | 276 +++-----
 drivers/watchdog/bcm2835_wdt.c                     |   2 +-
 drivers/watchdog/bcm7038_wdt.c                     |  30 +
 drivers/watchdog/booke_wdt.c                       | 244 ++++++--
 drivers/watchdog/da9062_wdt.c                      |  18 +
 drivers/watchdog/gpio_wdt.c                        |  59 +-
 drivers/watchdog/intel_oc_wdt.c                    |   1 +
 drivers/watchdog/max63xx_wdt.c                     |  24 +-
 drivers/watchdog/mtk_wdt.c                         |  63 ++
 drivers/watchdog/mtx-1_wdt.c                       | 245 --------
 drivers/watchdog/octeon-wdt-main.c                 |  10 +
 drivers/watchdog/orion_wdt.c                       | 118 ++--
 drivers/watchdog/pretimeout_panic.c                |   8 +-
 drivers/watchdog/qcom-wdt.c                        |  26 +
 drivers/watchdog/rzv2h_wdt.c                       |   2 -
 drivers/watchdog/s3c2410_wdt.c                     |  27 +
 drivers/watchdog/sp5100_tco.c                      |  36 +-
 drivers/watchdog/sp805_wdt.c                       |   6 -
 drivers/watchdog/stm32_iwdg.c                      |  65 +-
 drivers/watchdog/sunxi_wdt.c                       |  32 +
 drivers/watchdog/watchdog_pretimeout.c             |  45 +-
 include/dt-bindings/reset/mediatek,mt6768-wdt.h    |  19 +
 include/dt-bindings/reset/mediatek,mt6797-wdt.h    |  25 +
 include/dt-bindings/reset/mediatek,mt8163-wdt.h    |  23 +
 include/dt-bindings/reset/mt7629-resets.h          |   9 +
 include/linux/watchdog.h                           |   2 +-
 42 files changed, 1561 insertions(+), 679 deletions(-)
 create mode 100644 drivers/watchdog/arm_twd_wdt.c
 delete mode 100644 drivers/watchdog/mtx-1_wdt.c
 create mode 100644 include/dt-bindings/reset/mediatek,mt6768-wdt.h
 create mode 100644 include/dt-bindings/reset/mediatek,mt6797-wdt.h
 create mode 100644 include/dt-bindings/reset/mediatek,mt8163-wdt.h
