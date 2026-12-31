Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.234.120.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798761203;
	b=my/x4BZys5rG1QoIH+slx6rHOdBNWHVsgJmQq18EP9R67yiZAe259R95ZHueY7LYfrzj
	 w7+9UO9C0jt24T00uuwoc6N0MYQs4xnC6cw97eYvMFhjry49Lm0F6+vC4FdWNbRAAx1Yx
	 pVNJ9Dib+SCLQ+5Oaq7juBJuONxpyWc9/ydSKwDENEydHbjv7qZCaM20HCpTxclv5CSJj
	 MAHMF9q+6q/f3V9pPVpd3UKcrN1gT3rvKWN2waiICam6PkIIu3wlHxIQVT7WRax+M4Qza
	 CKKBrLax+/W+yBw1h5piwRTsUKGE0InbSX3q3L6/mvdaMUb7A3qsVkWT/6XHMD4bfMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798761203;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=8jaGX+8N5wR9gWTaT8JC9rVi9nw32mGW7WyetWDGwtY=;
	b=bav+fp9WJjfOjr0XymLdDMN2m/MLOu4Zn6UkMAncK78E0A9QX/xZO3uKd7v0pcwqjKiN
	 p+vrQS0LVfK0CchAM2rGu0eoYUy4Myc2xmSVcLy3sLf4dpqmzuxoV9QUpVcV6iZkW71Rq
	 tw0vkCsfbIT+BiaGyB8+TjYxJFFh/qPIXTIlFQBBQOXBvDQB2nuUKjaxD0AVF0AbIKMd/
	 eJU9eYmehbYo83sm3X5Y37wCMHfdUNuP4Z67umcK/vyfdja3MUChsJN7rghV5IO/lhQTg
	 zoF04RJ4KJc7Jc0diW7+RzYBi54rFFIXlNul7rWiXP2cLHuj5sav0Z0YzM0iFQHBpJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=erikinkinen.fi;
	spf=pass smtp.mailfrom=erikinkinen.fi;
	arc=none smtp.remote-ip=172.234.120.78
Received: from mail.erikinkinen.fi (mail.erikinkinen.fi [172.234.120.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7582B60A261C;
	Thu, 31 Dec 2026 23:53:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7582B60A261C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=erikinkinen.fi
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=erikinkinen.fi
Received: from toolbx (91-152-59-168.elisa-laajakaista.fi [91.152.59.168])
	by mail.erikinkinen.fi (Postfix) with ESMTPSA id C2AEB2022E;
	Thu, 31 Dec 2026 23:53:17 +0000 (UTC)
From: Erik Inkinen <erik.inkinen@erikinkinen.fi>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Arseniy Velikanov <me@adomerle.pw>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-watchdog@vger.kernel.org
Subject: [PATCH 5/8] watchdog: mediatek: Add MT6789 support
Date: Fri,  1 Jan 2027 01:53:05 +0200
Message-ID: <20261231-mt6789-initial-v1-5-285a59087049@erikinkinen.fi>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231-mt6789-initial-v1-0-285a59087049@erikinkinen.fi>
References: <20261231-mt6789-initial-v1-0-285a59087049@erikinkinen.fi>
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

The MT6789 connectivity driver asserts the MCU reset by writing
0x88001000 to WDT_SWSYSRST and releases it with 0x88000000.

Map the connectivity MCU reset to bit 12 and use the existing keyed
write sequence. Expose only this line so that consumers cannot select
undocumented bits in the same register.

Link: https://github.com/HelloVolla/android_kernel_volla_mt6789/blob/0b0e1435e568a4d2b5e9dceef0772bb1bc4786c5/drivers/misc/mediatek/connectivity/common/common_main/platform/mt6789_pos_gen.c#L95-L120
Signed-off-by: Erik Inkinen <erik.inkinen@erikinkinen.fi>
---
 drivers/watchdog/mtk_wdt.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/watchdog/mtk_wdt.c b/drivers/watchdog/mtk_wdt.c
index 45d56e8b5ef0..21cede2f362f 100644
--- a/drivers/watchdog/mtk_wdt.c
+++ b/drivers/watchdog/mtk_wdt.c
@@ -12,6 +12,7 @@
 #include <dt-bindings/reset/mt2712-resets.h>
 #include <dt-bindings/reset/mediatek,mt6735-wdt.h>
 #include <dt-bindings/reset/mediatek,mt6768-wdt.h>
+#include <dt-bindings/reset/mediatek,mt6789-wdt.h>
 #include <dt-bindings/reset/mediatek,mt6795-resets.h>
 #include <dt-bindings/reset/mediatek,mt6797-wdt.h>
 #include <dt-bindings/reset/mediatek,mt8167-wdt.h>
@@ -128,6 +129,15 @@ static const struct mtk_wdt_data mt6768_data = {
 	.toprgu_sw_rst_num = ARRAY_SIZE(mt6768_toprgu_sw_rst_tb),
 };
 
+static const u8 mt6789_toprgu_sw_rst_tb[] = {
+	[MT6789_TOPRGU_CONN_MCU_RST]	= 12,
+};
+
+static const struct mtk_wdt_data mt6789_data = {
+	.toprgu_sw_rst_tb = mt6789_toprgu_sw_rst_tb,
+	.toprgu_sw_rst_num = ARRAY_SIZE(mt6789_toprgu_sw_rst_tb),
+};
+
 static const struct mtk_wdt_data mt6795_data = {
 	.toprgu_sw_rst_num = MT6795_TOPRGU_SW_RST_NUM,
 };
@@ -654,6 +664,7 @@ static const struct of_device_id mtk_wdt_dt_ids[] = {
 	{ .compatible = "mediatek,mt6589-wdt", .data = &mt6589_data },
 	{ .compatible = "mediatek,mt6735-wdt", .data = &mt6735_data },
 	{ .compatible = "mediatek,mt6768-wdt", .data = &mt6768_data },
+	{ .compatible = "mediatek,mt6789-wdt", .data = &mt6789_data },
 	{ .compatible = "mediatek,mt6795-wdt", .data = &mt6795_data },
 	{ .compatible = "mediatek,mt6797-wdt", .data = &mt6797_data },
 	{ .compatible = "mediatek,mt6833-wdt" },
