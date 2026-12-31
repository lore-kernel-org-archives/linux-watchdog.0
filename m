Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.234.120.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798761362;
	b=KsMO3LyXr1bQFIx2TddSQSL7HJfODxPSIVeb0uoj1pBiaK5JAZcNbtKwzqXUrVD2SOUr
	 hbgAIqhBkrTqzzp4bq+VcnXpNm25NPJuR0dKTrxjwMma5ebx2VkpyL5dQBg6fnm/LEYF+
	 CnJ1y9dr7eTZ25bPHjTRihyAgcXZhZtiS2OdA1Bm/D79PeU4tA66JQlUS51garrojppqu
	 7se7dZ1CmdNoBsRRlEpWkL0H5T90zIq24NjSXddrxROsm7O2I0qZVMq0iaolnedkLEFK+
	 HLo07VAP6U+qFpDi8DIcwaawuw/oBx0xpbDjIS6nr8DjLN3weXplkHkXWkcp5haO5yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798761362;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=lPlyBP1EuOmCpa4vamwHATcEwdcHddhS9dGe2XJDq4A=;
	b=xzsDQaEUmHW5OuDGdeqg3BvJFuWDK8gj3gkJkLrAGLWsSFWPIT7QsPBT7Lcw8K7DSC3B
	 29fUquW25oy7ofy8wk2ptzVQ8/osp6m7JD4gwQdaXqvwHFT4MixfZoQ8HXoybE8E8Fegp
	 G9FDGioZuqYgxTmLYek2t1Q/b7S1Ii4kz9ZaKglk/p85+GXd/GSE70F/QjnoyYygGNlqP
	 XwnbMCXHhcaFfcZRL3N6WV4kAexgu2BeTl+EdtmYKmqDnOVo5S7i2QdNge6KOJFWN8ILm
	 8leedq/vVZ4gFMLPkPtuj2FQ3flqm4anRIbuTip09UAnyf64UO+1YLEu/FWFleL0A4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=erikinkinen.fi;
	spf=pass smtp.mailfrom=erikinkinen.fi;
	arc=none smtp.remote-ip=172.234.120.78
Received: from mail.erikinkinen.fi (mail.erikinkinen.fi [172.234.120.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE8E1606A68B;
	Thu, 31 Dec 2026 23:55:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE8E1606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=erikinkinen.fi
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=erikinkinen.fi
Received: from toolbx (91-152-59-168.elisa-laajakaista.fi [91.152.59.168])
	by mail.erikinkinen.fi (Postfix) with ESMTPSA id 6510B20233;
	Thu, 31 Dec 2026 23:55:58 +0000 (UTC)
From: Erik Inkinen <erik.inkinen@erikinkinen.fi>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Igor Belwon <igor.belwon@mentallysanemainliners.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-watchdog@vger.kernel.org
Subject: [PATCH 4/6] watchdog: mediatek: Add MT6878 support
Date: Fri,  1 Jan 2027 01:55:47 +0200
Message-ID: <20261231-mt6878-initial-v1-4-6f23e4566dd1@erikinkinen.fi>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231-mt6878-initial-v1-0-6f23e4566dd1@erikinkinen.fi>
References: <20261231-mt6878-initial-v1-0-6f23e4566dd1@erikinkinen.fi>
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

Match the MT6878 watchdog for timeout and restart support. The
MT6878 connectivity power sequence uses bit 0 of CONN_PWR_CON in
the system power manager. It does not establish a reset assignment
in the watchdog.

Leave the match data empty to avoid registering MT6589 reset lines
on systems that supply the older fallback compatible.

Link: https://github.com/HelloVolla/android_kernel_modules_volla_mt6878/blob/bc3a2f54403e608257b3f0780002c8355578ce2b/connectivity/conninfra/conn_drv/connv2/platform/mt6878/mt6878_pos_gen.c#L382-L384
Signed-off-by: Erik Inkinen <erik.inkinen@erikinkinen.fi>
---

To recover from a connectivity failure, the vendor driver powers
down the shared domain and restarts the radios that were active [1].
The system power manager (SPM) provides the active-low reset for
that domain at bit 0 of CONN_PWR_CON (0x1c001e04) [2].

The connectivity block also has its own reset generator (CONN_RGU_ON).
For example, the Wi-Fi and Bluetooth drivers reset their CPUs through
bit 0 at 0x18000120 and 0x18000124, respectively [3, 4].

I could not verify any independent subsystem reset lines in TOPRGU.
As on MT6833 and MT6895, leaving the match data unset lets the driver
handle timeouts and system restarts without registering a reset
controller.

[1] https://github.com/HelloVolla/android_kernel_modules_volla_mt6878/blob/bc3a2f54403e608257b3f0780002c8355578ce2b/connectivity/conninfra/conn_drv/connv2/core/conninfra_core.c#L529-L545
[2] https://github.com/HelloVolla/android_kernel_device_modules_volla_mt6878/blob/d0edcbdc94a12c557b296e6e821f1c2986a191b0/drivers/misc/mediatek/lpm/modules/include/mt6878/spm_reg.h#L2259-L2269
[3] https://github.com/HelloVolla/android_kernel_modules_volla_mt6878/blob/bc3a2f54403e608257b3f0780002c8355578ce2b/connectivity/wlan/core/gen4m/chips/soc7_0/soc7_0.c#L1356-L1364
[4] https://github.com/HelloVolla/android_kernel_modules_volla_mt6878/blob/bc3a2f54403e608257b3f0780002c8355578ce2b/connectivity/bt/mt66xx/include/btif/platform_6878.h#L1224-L1236

 drivers/watchdog/mtk_wdt.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/watchdog/mtk_wdt.c b/drivers/watchdog/mtk_wdt.c
index 45d56e8b5ef0..e678acd0ffad 100644
--- a/drivers/watchdog/mtk_wdt.c
+++ b/drivers/watchdog/mtk_wdt.c
@@ -657,6 +657,7 @@ static const struct of_device_id mtk_wdt_dt_ids[] = {
 	{ .compatible = "mediatek,mt6795-wdt", .data = &mt6795_data },
 	{ .compatible = "mediatek,mt6797-wdt", .data = &mt6797_data },
 	{ .compatible = "mediatek,mt6833-wdt" },
+	{ .compatible = "mediatek,mt6878-wdt" },
 	{ .compatible = "mediatek,mt6895-wdt" },
 	{ .compatible = "mediatek,mt7629-wdt", .data = &mt7629_data },
 	{ .compatible = "mediatek,mt7986-wdt", .data = &mt7986_data },
