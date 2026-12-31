Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.234.120.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798761278;
	b=CJ56gKwI4mcoHs2qB/FtL+TUSm70QC19Wtt5c0iUiVDCu4QUksDhXYzBfuhK+xc8XdhI
	 +kNz4oBkEdHZCrG3d0ACuS6hgKOWyOHqZ9D4yZtuMfdVzCD6cBHz2F+AV/cSBh/oAiobz
	 97z+91ZwuuT5ietaJnT1zX8estFQFVJgJkDHgwPYfSJ1sXxbGYwyOD9lB6zb5beMsCwbd
	 STThrfXZ30mqbZnBsqD6QgWTAlAfkpyZ3Iqi3dXgqFRi2fw2qG6PnCUKOYQw17lTq7k7h
	 NUXPPcSuaKCAtHLQR3z4eBsl0h3GvpcNwuQepjwlVPTmYmXf6RTL1jieouoQaExydhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798761278;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=6+uHIAwdnRGl5Vu5sZLsfS30HYlRSHBhD78H5/E5bSE=;
	b=FFPQR0mIxYrFLXWU3/yqTohu9KT2sFIc/rdcu8prrjI0QZ+3/RTtmkrf0Trrh7WZO7LP
	 SieHEeIkgmwuJWNksgvex2EeIg+pp2/bK349y0Y5TptMNg7495tzgmZ4SUUagANUx9IhV
	 ZsFrJqL5CctrqnLHDWriAPJzmBnYmaWZ2fnP+pWkYT3vFGva5Y4+qemGg0cmhf3sGj+M9
	 PTTWJQabkilekKQs2IW6hrfWGLBJeKZ0f5LbTr6tB0DtSErmPc3fcP3xqpP6UvpYUyMQb
	 OBfDDl0eBEeWuKlTk9TvrvZhxV3DiiWhqk5R+mkCmIzFM3g+0n4e+Ta73vrZ7FaGG1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=erikinkinen.fi;
	spf=pass smtp.mailfrom=erikinkinen.fi;
	arc=none smtp.remote-ip=172.234.120.78
Received: from mail.erikinkinen.fi (mail.erikinkinen.fi [172.234.120.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6232060A261A;
	Thu, 31 Dec 2026 23:54:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6232060A261A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=erikinkinen.fi
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=erikinkinen.fi
Received: from toolbx (91-152-59-168.elisa-laajakaista.fi [91.152.59.168])
	by mail.erikinkinen.fi (Postfix) with ESMTPSA id 3DD842022B;
	Thu, 31 Dec 2026 23:54:34 +0000 (UTC)
From: Erik Inkinen <erik.inkinen@erikinkinen.fi>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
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
Subject: [PATCH 5/7] watchdog: mediatek: Add MT6877 support
Date: Fri,  1 Jan 2027 01:54:23 +0200
Message-ID: <20261231-mt6877-initial-v1-5-f92ca163cf21@erikinkinen.fi>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231-mt6877-initial-v1-0-f92ca163cf21@erikinkinen.fi>
References: <20261231-mt6877-initial-v1-0-f92ca163cf21@erikinkinen.fi>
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

On MT6877 the connectivity reset is at offset 0x200, bit 12, and
the GPU reset is at offset 0x208, bit 2. A table of bit numbers
relative to WDT_SWSYSRST cannot describe both registers.

Allow a reset ID to select a register, bit and settling time. Keep
a pointer to the SoC data instead of copying each reset field into
the device. Preserve the existing single-register paths.

Replace the high byte with the write key on each banked update.
Flush the GPU write before waiting 10 us after each edge, as required
by the vendor GPU reset sequence.

Link: https://github.com/HelloVolla/android_kernel_modules_volla_mt6877/blob/27187a69f78f08421d3d1c65e5f1ec24b6ec4fd5/connectivity/conninfra/conn_drv/connv2/platform/mt6877/include/mt6877_consys_reg_offset.h#L56-L57
Link: https://github.com/HelloVolla/android_kernel_modules_volla_mt6877/blob/27187a69f78f08421d3d1c65e5f1ec24b6ec4fd5/connectivity/conninfra/conn_drv/connv2/platform/mt6877/mt6877_pos.c#L1478-L1484
Link: https://github.com/xiaomi-mediatek-devs/android_kernel_xiaomi_mt6877/blob/e01b96d7bb9312eb87f88d0fba118c26a0fc3484/drivers/gpu/mediatek/gpufreq/v1/mt6877/mtk_gpufreq_plat.c#L3880-L3894
Signed-off-by: Erik Inkinen <erik.inkinen@erikinkinen.fi>
---
 drivers/watchdog/mtk_wdt.c | 73 +++++++++++++++++++++++++++-----------
 1 file changed, 52 insertions(+), 21 deletions(-)

diff --git a/drivers/watchdog/mtk_wdt.c b/drivers/watchdog/mtk_wdt.c
index 45d56e8b5ef0..191e6a4df9a8 100644
--- a/drivers/watchdog/mtk_wdt.c
+++ b/drivers/watchdog/mtk_wdt.c
@@ -14,6 +14,7 @@
 #include <dt-bindings/reset/mediatek,mt6768-wdt.h>
 #include <dt-bindings/reset/mediatek,mt6795-resets.h>
 #include <dt-bindings/reset/mediatek,mt6797-wdt.h>
+#include <dt-bindings/reset/mediatek,mt6877-wdt.h>
 #include <dt-bindings/reset/mediatek,mt8167-wdt.h>
 #include <dt-bindings/reset/mt7986-resets.h>
 #include <dt-bindings/reset/mt8183-resets.h>
@@ -63,6 +64,7 @@
 #define WDT_SWRST_KEY		0x1209
 
 #define WDT_SWSYSRST		0x18U
+#define WDT_SWSYS_RST_KEY_MASK	GENMASK(31, 24)
 #define WDT_SWSYS_RST_KEY	0x88000000
 
 #define WDT_SWSYSRST_EN		0xfc
@@ -85,13 +87,18 @@ struct mtk_wdt_dev {
 	struct reset_controller_dev rcdev;
 	bool disable_wdt_extrst;
 	bool reset_by_toprgu;
-	bool has_swsysrst_en;
-	const u8 *toprgu_sw_rst_tb;
-	int toprgu_sw_rst_num;
+	const struct mtk_wdt_data *soc;
+};
+
+struct mtk_wdt_reset {
+	u16 reg;
+	u8 bit;
+	u8 delay_us;
 };
 
 struct mtk_wdt_data {
 	const u8 *toprgu_sw_rst_tb;
+	const struct mtk_wdt_reset *reset_map;
 	const int toprgu_sw_rst_num;
 	const bool has_swsysrst_en;
 };
@@ -157,6 +164,16 @@ static const struct mtk_wdt_data mt6797_data = {
 	.toprgu_sw_rst_num = ARRAY_SIZE(mt6797_toprgu_sw_rst_tb),
 };
 
+static const struct mtk_wdt_reset mt6877_resets[] = {
+	[MT6877_TOPRGU_CONN_RST] = { .reg = 0x200, .bit = 12 },
+	[MT6877_TOPRGU_MFG_RST] = { .reg = 0x208, .bit = 2, .delay_us = 10 },
+};
+
+static const struct mtk_wdt_data mt6877_data = {
+	.reset_map = mt6877_resets,
+	.toprgu_sw_rst_num = ARRAY_SIZE(mt6877_resets),
+};
+
 static const struct mtk_wdt_data mt7629_data = {
 	.toprgu_sw_rst_num = MT7629_TOPRGU_SW_RST_NUM,
 };
@@ -242,34 +259,49 @@ static void toprgu_reset_sw_en_unlocked(struct mtk_wdt_dev *data,
 static int toprgu_reset_update(struct reset_controller_dev *rcdev,
 			       unsigned long id, bool assert)
 {
-	unsigned int tmp;
+	struct mtk_wdt_dev *data = container_of(rcdev, struct mtk_wdt_dev, rcdev);
+	const struct mtk_wdt_data *soc = data->soc;
+	unsigned int reg = WDT_SWSYSRST;
+	unsigned int delay_us = 0;
 	unsigned long flags;
-	struct mtk_wdt_dev *data =
-		 container_of(rcdev, struct mtk_wdt_dev, rcdev);
-
-	if (data->toprgu_sw_rst_tb) {
-		if (id >= data->toprgu_sw_rst_num) {
-			dev_err(rcdev->dev, "Invalid reset ID: %lu (>=%u)\n",
-				id, data->toprgu_sw_rst_num);
-			return -EINVAL;
-		}
-		id = data->toprgu_sw_rst_tb[id];
+	u32 tmp;
+
+	if ((soc->reset_map || soc->toprgu_sw_rst_tb) &&
+	    id >= soc->toprgu_sw_rst_num)
+		return -EINVAL;
+
+	if (soc->reset_map) {
+		const struct mtk_wdt_reset *rst = &soc->reset_map[id];
+
+		reg = rst->reg;
+		delay_us = rst->delay_us;
+		id = rst->bit;
+	} else if (soc->toprgu_sw_rst_tb) {
+		id = soc->toprgu_sw_rst_tb[id];
 	}
 
 	spin_lock_irqsave(&data->lock, flags);
 
-	if (assert && data->has_swsysrst_en)
+	if (assert && soc->has_swsysrst_en)
 		toprgu_reset_sw_en_unlocked(data, id, true);
 
-	tmp = readl(data->wdt_base + WDT_SWSYSRST);
+	tmp = readl(data->wdt_base + reg);
+	if (soc->reset_map)
+		tmp &= ~WDT_SWSYS_RST_KEY_MASK;
 	if (assert)
 		tmp |= BIT(id);
 	else
 		tmp &= ~BIT(id);
 	tmp |= WDT_SWSYS_RST_KEY;
-	writel(tmp, data->wdt_base + WDT_SWSYSRST);
+	writel(tmp, data->wdt_base + reg);
+
+	if (delay_us) {
+		/* Flush the write before timing the reset edge. */
+		readl(data->wdt_base + reg);
+		udelay(delay_us);
+	}
 
-	if (!assert && data->has_swsysrst_en)
+	if (!assert && soc->has_swsysrst_en)
 		toprgu_reset_sw_en_unlocked(data, id, false);
 
 	spin_unlock_irqrestore(&data->lock, flags);
@@ -599,9 +631,7 @@ static int mtk_wdt_probe(struct platform_device *pdev)
 
 	wdt_data = of_device_get_match_data(dev);
 	if (wdt_data) {
-		mtk_wdt->toprgu_sw_rst_num = wdt_data->toprgu_sw_rst_num;
-		mtk_wdt->toprgu_sw_rst_tb = wdt_data->toprgu_sw_rst_tb;
-		mtk_wdt->has_swsysrst_en = wdt_data->has_swsysrst_en;
+		mtk_wdt->soc = wdt_data;
 
 		err = toprgu_register_reset_controller(pdev,
 						       wdt_data->toprgu_sw_rst_num);
@@ -657,6 +687,7 @@ static const struct of_device_id mtk_wdt_dt_ids[] = {
 	{ .compatible = "mediatek,mt6795-wdt", .data = &mt6795_data },
 	{ .compatible = "mediatek,mt6797-wdt", .data = &mt6797_data },
 	{ .compatible = "mediatek,mt6833-wdt" },
+	{ .compatible = "mediatek,mt6877-wdt", .data = &mt6877_data },
 	{ .compatible = "mediatek,mt6895-wdt" },
 	{ .compatible = "mediatek,mt7629-wdt", .data = &mt7629_data },
 	{ .compatible = "mediatek,mt7986-wdt", .data = &mt7986_data },
