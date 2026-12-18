Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797570143;
	b=occ4CXKQzCK9kZqg+iudUeU2DtyN9XOUrUE3kcjnQ5XeIwnSHiUBiRSdcS1392d64x2f
	 cDSl8xhNDMzSNaVTzahQleyJ6+OGCiQiKW3xQ6FAHYU0EnsjmSRZ8R7/twFm8024Vpr4x
	 Ft1VziwuaJvXoXrhULgrUTLB/jxyZU0y/L0fJBoMRHX0z0BVDep/MH+nwpP3snd0z3uYa
	 5EIsK0J5TJSa4/W+M71NduVNkxY1ONC+2K10djQC9eQqWnuCb3+HOxQSehkRFZzpWhZgC
	 rfj991dAcw0Iu9jrQ8L0p03Gh8qD1L/hYwS57T1DV4RxE9d/qlGk2tw5a87t3cFG0xA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797570143;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=g/AkG+GCkDdqfyIPmxAlftL72hO9xsemO5gXWGPB4mk=;
	b=My15PJmRKqDJ6hgGTMV1WYQYAhckkhOXx5a9mdcjdgkIxfmER4Ihlp2cM1Os5Rsu3oLl
	 Zw/S58EYbT9RDmXBXBL8f7ozpUT5ajT2M8+6alGCXyWJecGTlL5o+IhOCdjjd8d7LLhwr
	 qO1Ha9hDcxob5v8NoWKbzQ/gI2qTuRHQVEd2Ew6s/ECR9TAxobdluxIJvYcF43mr+JhAr
	 SXRdV34P3z5LzWEf2mLFQAqri7bdjfwnGimqaGSS+Wtj2+unliDZXtzoZ+8/LgbXuZze4
	 T5ik7Tz1r7IgvRX7PEbusNtmSSK+bVsGX5O0T3oCVl5A7RS2QG+0FBv0YpWZOio5U4Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YiWPb20S;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 367A0606A32C;
	Fri, 18 Dec 2026 05:02:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YiWPb20S
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797570143;
	b=mPtA+Te1TcV9qynqLCwzW1Dne/m+eqPDHgL+Zbu28JdgBxXQE9H9TI2Sj+SBOLDE03ZB
	 f7QIM04DDSfWQKOm+nbSktR2a9kOYOEKSn3DU3pzhBxEaVltqdRKwtNIWU1bOHvousbyM
	 QSjNfec7EhXHDkSM2svlSjrhfKluRzXCkwgt93hbWbJI8TooHUv7U/WdYNa4che0pGtif
	 RxG0GW+/Wz8/G1nJVN+UkjeWhfifMF6g/nxtaZcdVP2S8XCXruNBBW6Ju00FNfUErFLex
	 9HS7f7lg8Ie54m0t+MMMHzxSPalH2VR3akOAuJ2zJ/qe8g9VhPeb0TpqL2IMw7DVdag==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797570143;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=g/AkG+GCkDdqfyIPmxAlftL72hO9xsemO5gXWGPB4mk=;
	b=i8wgviGjOJ2sEwnl9lldGSj3/jb0uxJxiWW8wWXUHUkGS0boAzTXEHW9vfTpFoTcnK7b
	 /VLWG7Gt/ZoaZwFF4BbgX8l19uUHCzBOa7j2JmtS6Bn3PQG3AQyi7FyKD7zZOA2g6KifF
	 VLeQK5NChke0LwA92z1y8ptwExR9oaZRkaSyNgchFnsNG5dXcB5Akpg9w5VwNwjY18e8a
	 W1fO19UiLLTYLIwmx9LE5Gu0EyVv3UIiyp2klZ5PDRRv4cszWorpnhtA+OtNmMak4Dz+y
	 YzXD3BvRr+v62TINU+WDTxRRU/v6Jalb1mrczIawVdPEfmRG3xyVkamKkMK9P4PKigg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 501661F000D9;
	Fri, 18 Dec 2026 05:02:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797570143;
	bh=g/AkG+GCkDdqfyIPmxAlftL72hO9xsemO5gXWGPB4mk=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=YiWPb20SeFkiex70IlkSovtUZY0W7v3cPoQvkRSBOX3lgdZbBv/73mbxSTF6JjjkU
	 VLtpyv6lrujvpATdql40Y1FHLQG2eRksD3fm9ITPqsSvOH5U/kQLfD4RvZl6YzYIcb
	 ci0tu6g1HlrY3P4hyoYIT0VDJE3UST1WkFYJjnJGbWKUcgqZPqp641wchr1+jW+ZTJ
	 bLZbN5eseMfvMW6mJryu90fRPuRfw9hPudzCke3szgtU/52kLycHyvPGUszsPArdO4
	 DVhao/N3DKTZlhSHiXpWkYM4B0UPxZB8qjiU1oH7qkqEz6mTBua0eFnxzD0mOMFmqB
	 Cf5MRh8ffze1A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A32BE495DF;
	Fri, 18 Dec 2026 05:02:21 +0000 (UTC)
From: Haipeng Lin via B4 Relay <devnull+jimmie.lin.gmail.com@kernel.org>
Subject: [PATCH 0/6] arm64: dts: mediatek: add MT6835 and Motorola Moto Pad
 2026 (sycamore)
Date: Fri, 18 Dec 2026 00:02:06 -0500
Message-Id: <20261218-b4-mt6835-minimal-v1-0-3020a777e8e6@gmail.com>
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MQQqAIBBA0avErBtQK4uuEi3MphpIC40IpLsnL
 d/i/wSRAlOEvkgQ6ObIh8+QZQF2M34l5DkblFBaKqlxqtFduqsadOzZmR3NbJtKtLK2VkPuzkA
 LP/9zGN/3A3dwN+xjAAAA
X-Change-ID: 20261216-b4-mt6835-minimal-adc530714cc6
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Sean Wang <sean.wang@mediatek.com>, 
 Wim Van Sebroeck <wim@linux-watchdog.org>, 
 Guenter Roeck <linux@roeck-us.net>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-watchdog@vger.kernel.org, Haipeng Lin <jimmie.lin@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797570141; l=4829;
 i=jimmie.lin@gmail.com; s=20261011; h=from:subject:message-id;
 bh=Mjjy1UMoT4eLkgXdUx27NavyVO5ivBHl4/s3IQ4JMy4=;
 b=CgzAE6WDDSOuj1bJfziUEef56vtjuUGE/7RBzooBObo+ZlboNIQSK6wgFq48qLUtMbWdBLPWN
 7dvMi4XQLm8CvZyMtQsb0L0ei8pUBuS+PhMcuojYuHgKg//O5WxU5mP
X-Developer-Key: i=jimmie.lin@gmail.com; a=ed25519;
 pk=3KDRF1RQ/9A7ZUVTdRVEZnVrGltdmq1bRocsOYeXezI=
X-Endpoint-Received: by B4 Relay for jimmie.lin@gmail.com/20261011 with
 auth_id=1164
X-Original-From: Haipeng Lin <jimmie.lin@gmail.com>
Reply-To: jimmie.lin@gmail.com

Hi,

This series adds initial devicetree support for the MediaTek MT6835
(Dimensity 6300, also sold as MT8755 for tablets) SoC and the Motorola
Moto Pad (2026) (XT2575, "sycamore"), a rebranded Lenovo Idea Tab 11.

The SoC dtsi is currently scoped to the blocks supported by existing
mainline drivers:
- 6x Cortex-A55, 2x Cortex-A76
  Cache info is read from CCSIDR_EL1 (private per-core L2, shared L3)
  Two cpufreq-hw performance domains.
- PSCI core-off and cluster-off idle states.
  Deeper states involve proprietary SPM and are not included.
- gic-v3 with per-cluster ppi-partitions for the A55, A76 PMUs.
- Fixed 26 MHz oscillator and derived 13 MHz clock.
- Architected timer (firmware programs CNTFRQ_EL0 to 13 MHz), system
  timer (broadcast timer), and MediaTek TOPRGU watchdog.

The board DTS adds the memory node, which the bootloader updates at boot
with the detected DRAM layout.

The watchdog uses a standalone compatible rather than falling back to
mediatek,mt6589-wdt since the fallback implies MT6589's 12 TOPRGU reset
lines and the MT6835 reset layout is not known. MT6833 and MT6895 in
-next appear to have the same situation.

Patch 3 matches mediatek,mt6835-wdt in mtk_wdt without reset data. The
bootloader leaves this watchdog enabled with a 31 s timeout, so patch 5
has a runtime dependency on patch 2 and 3 to stay up past 31 s.

The pin controller series was sent separately [1] and has no dependency
with this series. This is a minimal series to start mainline support of
this SoC. Clocks, power domains, PMIC, UFS, USB, and display will 
follow in later series and run on a downstream bring-up tree [2].

Hardware addresses, interrupts, capacities, and idle latencies were
checked against MediaTek's downstream mt6835.dts [3] from Motorola's
GPL source release and verified on the tablet.

Bootloader notes:
Lenovo's build of MediaTek LK refuses to boot unless the DTB provides
certain nodes it expects (SCP, VCP, empty emicen/emimpu/emiisu nodes,
and /product_region). Because those do not describe mainline kernel
hardware, they are kept out of this series and merged at test time with
fdtoverlay [4], alongside a minimal placeholder dtbo overlay for LK's
dtbo partition (details in [5]).

Testing:
This tablet has no accessible UART and the minimal series has no USB or
display, so the series was tested headless with a small initramfs that
checks at 50 s uptime that:
- all 8 CPUs are online; 
- systimer is the broadcast timer;
- both clusters enter the PSCI idle states;
- cpufreq exposes both cluster policies;
- mtk-wdt is bound;
- both PMUs are registered;
- sysfs cache topology matches the DT.
Then it reboots the (originally Android) tablet into fastboot at 70 s
on pass, or later on failure. It was observed that the tablet rebooted
into fastboot at 70 s confirming all checks passed (and mtk-wdt was
correct or the watchdog set up by LK would have restarted the device at
~31 s).

Verified with dt_binding_check and `make CHECK_DTBS=y W=1` for
mediatek/mt6835-lenovo-sycamore.dtb.

LLM assisted with translating nodes and hardware characteristics from
the vendor device tree and debugging the various ways LK rejects the
DTB when booting mainline, and final on-device testing.

Thanks,

[1] https://lore.kernel.org/lkml/20261217-mt6835-pinctrl-v1-0-d20dbbb65f03@gmail.com
[2] https://github.com/jimmielin/linux/tree/xt2575-mainline
[3] https://github.com/MotorolaMobilityLLC/kernel-mtk/blob/MMI-W1WEOS36.48-22-3-3-4-9/arch/arm64/boot/dts/mediatek/mt6835.dts
[4] https://github.com/jimmielin/xt2575-mainline-linux/blob/main/dtbo/sycamore-lk.dtso
[5] https://github.com/jimmielin/xt2575-mainline-linux/blob/main/docs/booting.md

Signed-off-by: Haipeng Lin <jimmie.lin@gmail.com>
---
Haipeng Lin (6):
      dt-bindings: arm: mediatek: add Motorola Moto Pad 2026 (sycamore)
      dt-bindings: watchdog: mediatek,mtk-wdt: add MT6835
      watchdog: mediatek: add MT6835
      dt-bindings: timer: mediatek,timer: add MT6835 system timer
      arm64: dts: mediatek: add MT6835 SoC
      arm64: dts: mediatek: add Motorola Moto Pad 2026 (sycamore)

 .../devicetree/bindings/arm/mediatek.yaml          |   4 +
 .../devicetree/bindings/timer/mediatek,timer.yaml  |   1 +
 .../bindings/watchdog/mediatek,mtk-wdt.yaml        |   1 +
 arch/arm64/boot/dts/mediatek/Makefile              |   1 +
 .../boot/dts/mediatek/mt6835-lenovo-sycamore.dts   |  22 ++
 arch/arm64/boot/dts/mediatek/mt6835.dtsi           | 426 +++++++++++++++++++++
 drivers/watchdog/mtk_wdt.c                         |   1 +
 7 files changed, 456 insertions(+)
---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261216-b4-mt6835-minimal-adc530714cc6

Best regards,
-- 
Haipeng Lin <jimmie.lin@gmail.com>


