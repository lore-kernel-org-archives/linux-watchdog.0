Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=141.14.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797282899;
	b=T34xlKS7vxL2OEFQ7MuYAoM9kczqYYUB49auvuc+bROH5eAHe83iKT5bWHQrWMTifAKz
	 HOFMOTAMFytcQcBJaxDsKKVPeCV6Q5gQgMo1rXpTMeKexjlpSdBJsY+IA1XsaNSZni9dc
	 GCAJTX0/MTO/InwxE4g6K787i/l9z+tP2JxglgwEuIm9sszlS4gZD/k/IJwUWrMn7i88m
	 WX6D90eLnA9hmm4G2xVoqh4S0wtbmJtgx3YpDfLHqZFZssp6NDK8lyFnRlQYHW1LTdp7q
	 9XROTIGEkgAYJLbDGJc5nZTZL7drRWsmxfp2R6f1O4/9SE1iEsfRqa904DfgIKdFvxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797282899;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:DKIM-Signature;
	bh=xYYlrre/OOZRoj21hN9McnfZGx+LuoX9/DvfwqtbcCo=;
	b=N5AHrSWOoOtrXog7/DzO3e2nPp/r4R+QyTI6ppxg3ysHjKsZEUE4D/01yNwO7OI8NiYI
	 luUJ9OHWPLsRCpaVMyxrCYAlkrQF4Ixiwv7KvTeir1zWAW2WHi8ex90A0t9Jy//2cIvNG
	 nsPV/W8RCkiVcnLVasdQWWAArAopMvjjfyys9Po5aKcuOlWKr3SsvoZTL9RB0OEdrlgaK
	 bvofrEStKiAxR5ghnMCg2+MlMfS2BaOeDPbqK95okA0jrazOUbDt0dcCuzPSlNc75p7J5
	 pZNxhF/GYml7kkSTyGq3GtW8PQmkIKQcpa3olbbksN3u6Y81ctFlMqweTpELG4+gyGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=molgen.mpg.de;
	spf=pass smtp.mailfrom=molgen.mpg.de;
	dkim=pass header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=HBmX13iZ;
	arc=none smtp.remote-ip=141.14.17.11
Received: from mx3.molgen.mpg.de (mx3.molgen.mpg.de [141.14.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 752AD606A31F;
	Mon, 14 Dec 2026 21:14:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 752AD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=HBmX13iZ
Received: from abreu (ip-095-090-243-030.vkd79.pools.vodafone-ip.de [95.90.243.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id B492B4C5E4F565;
	Mon, 14 Dec 2026 22:13:13 +0100 (CET)
From: Paul Menzel <pmenzel@molgen.mpg.de>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>
Cc: Paul Menzel <pmenzel@molgen.mpg.de>,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	David Virag <virag.david003@gmail.com>,
	Umer Uddin <umer.uddin@mentallysanemainliners.org>,
	linux-watchdog@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org
Subject: [PATCH v2 2/3] watchdog: s3c2410_wdt: Add Exynos7885 support
Date: Mon, 14 Dec 2026 22:11:59 +0100
Message-ID: <20261214211201.1020786-6-pmenzel@molgen.mpg.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214211201.1020786-2-pmenzel@molgen.mpg.de>
References: <20261214211201.1020786-2-pmenzel@molgen.mpg.de>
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
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=molgen.mpg.de; s=20260906; 
	t=1797282794; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=xYYlrre/OOZRoj21hN9McnfZGx+LuoX9/DvfwqtbcCo=; 
	b=HBmX13iZCm/UrREuDYzNR79uIMtGvYy8xc+r1ipGBP3oT2MgboXPJ3J9zh+mSLG6IKFX/ihuGpyv
	J8G7fWBBhiTzz+3mi7rDkMfFygUenlDbHbAIRJT/4aQf8jhImbs/olqZOyR5j3ulharNrt9YbbNq+o
	CapjfNK3So79bu66BjnZ7xzUvYxohE0wXe1lpvx3nh9uU/DbvXs2s+k15FauNrB7uBC9jCPZSDfPD/
	2A0wjWCZbj0sAd+d3YDm+oyd9Afbv8Piw2HTUokMIlc0HbtTqvchwZEInZ4nuC9RRFNMCcuHhDxYbO
	qiUq5V/674HrN5ayhb8FaoyoqzVObIIg==

The Exynos7885 has two watchdogs, WDT_CLUSTER0 at 0x10050000 and
WDT_CLUSTER1 at 0x10060000. Both are controlled through the same PMU
registers as on Exynos7 (DISABLE_WDT 0x408, MASK_WDT_RESET 0x40c,
RST_STAT 0x404), with bit 23 for cluster 0 and bit 24 for cluster 1.
Select the variant with samsung,cluster-index, as on Exynos850.

Samsung’s vendor kernel for the Galaxy Tab A 10.1 (2019) uses only the
cluster 1 watchdog, through its "samsung,exynos8-wdt" variant (mask and
reset status bit 24), and that kernel’s log on the SM-T510 shows it:

    s3c2410-wdt 10060000.watchdog: DISABLE_WDT reg val:  ffffffff, MASK_WDT_RESET reg val: ffffffff
    s3c2410-wdt 10060000.watchdog: DISABLE_WDT reg val:  feffffff, MASK_WDT_RESET reg val: feffffff
    s3c2410-wdt 10060000.watchdog: Mask_wdt_reset set false done, mask = 0

The cluster 0 watchdog runs from reset (WTCON 0x8021) with its reset
masked by bit 23; clearing that bit and letting it expire resets the
SoC with RST_STAT 0x00800000.

Tested on the Samsung Galaxy Tab A 10.1 (2019, Wi-Fi, SM-T510) with
both watchdogs enabled and `s3c2410_wdt.tmr_atboot=1
s3c2410_wdt.tmr_margin=60`: both probe,

    s3c2410-wdt 10050000.watchdog: watchdog active, reset enabled, irq disabled
    s3c2410-wdt 10060000.watchdog: watchdog active, reset enabled, irq disabled

and DISABLE_WDT and MASK_WDT_RESET then read 0xfe7fffff. Closing one
of them without the magic character, while the other is still petted,
resets the SoC 60 s later; in the next boot, RST_STAT reads 0x00800000
for cluster 0 and 0x01000000 for cluster 1, against 0x20000000 after a
software reset.

Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>
---

Notes:
    Changes in v2:
    - Add the cluster 0 variant (PMU bit 23), selected with
      samsung,cluster-index (Sashiko).
    - Test both watchdogs on the SM-T510.
    
    Prepared with Claude Code (claude-opus-5-5): vendor source lookup, the probe of the cluster 0 watchdog, the change, the commit message, the schema checks and the test runs on the SM-T510.

 drivers/watchdog/s3c2410_wdt.c | 29 +++++++++++++++++++++++++++--
 1 file changed, 27 insertions(+), 2 deletions(-)

diff --git a/drivers/watchdog/s3c2410_wdt.c b/drivers/watchdog/s3c2410_wdt.c
index ab04ae9374d25..d40f27159c131 100644
--- a/drivers/watchdog/s3c2410_wdt.c
+++ b/drivers/watchdog/s3c2410_wdt.c
@@ -259,6 +259,26 @@ static const struct s3c2410_wdt_variant drv_data_exynos7 = {
 		  QUIRK_HAS_PMU_RST_STAT | QUIRK_HAS_PMU_AUTO_DISABLE,
 };
 
+static const struct s3c2410_wdt_variant drv_data_exynos7885_cl0 = {
+	.disable_reg = EXYNOS5_WDT_DISABLE_REG_OFFSET,
+	.mask_reset_reg = EXYNOS5_WDT_MASK_RESET_REG_OFFSET,
+	.mask_bit = 23,
+	.rst_stat_reg = EXYNOS5_RST_STAT_REG_OFFSET,
+	.rst_stat_bit = 23,
+	.quirks = QUIRK_HAS_WTCLRINT_REG | QUIRK_HAS_PMU_MASK_RESET |
+		  QUIRK_HAS_PMU_RST_STAT | QUIRK_HAS_PMU_AUTO_DISABLE,
+};
+
+static const struct s3c2410_wdt_variant drv_data_exynos7885_cl1 = {
+	.disable_reg = EXYNOS5_WDT_DISABLE_REG_OFFSET,
+	.mask_reset_reg = EXYNOS5_WDT_MASK_RESET_REG_OFFSET,
+	.mask_bit = 24,
+	.rst_stat_reg = EXYNOS5_RST_STAT_REG_OFFSET,
+	.rst_stat_bit = 24,
+	.quirks = QUIRK_HAS_WTCLRINT_REG | QUIRK_HAS_PMU_MASK_RESET |
+		  QUIRK_HAS_PMU_RST_STAT | QUIRK_HAS_PMU_AUTO_DISABLE,
+};
+
 static const struct s3c2410_wdt_variant drv_data_exynos850_cl0 = {
 	.mask_reset_reg = EXYNOS850_CLUSTER0_NONCPU_INT_EN,
 	.mask_bit = 2,
@@ -420,6 +440,8 @@ static const struct of_device_id s3c2410_wdt_match[] = {
 	  .data = &drv_data_exynos5515 },
 	{ .compatible = "samsung,exynos7-wdt",
 	  .data = &drv_data_exynos7 },
+	{ .compatible = "samsung,exynos7885-wdt",
+	  .data = &drv_data_exynos7885_cl0 },
 	{ .compatible = "samsung,exynos850-wdt",
 	  .data = &drv_data_exynos850_cl0 },
 	{ .compatible = "samsung,exynos8855-wdt",
@@ -745,7 +767,8 @@ s3c2410_get_wdt_drv_data(struct platform_device *pdev, struct s3c2410_wdt *wdt)
 	}
 
 	/* Choose Exynos850/ExynosAutov9 driver data w.r.t. cluster index */
-	if (variant == &drv_data_exynos850_cl0 ||
+	if (variant == &drv_data_exynos7885_cl0 ||
+	    variant == &drv_data_exynos850_cl0 ||
 	    variant == &drv_data_exynosautov9_cl0 ||
 	    variant == &drv_data_exynos8855_cl0 ||
 	    variant == &drv_data_gs101_cl0 ||
@@ -763,7 +786,9 @@ s3c2410_get_wdt_drv_data(struct platform_device *pdev, struct s3c2410_wdt *wdt)
 		case 0:
 			break;
 		case 1:
-			if (variant == &drv_data_exynos850_cl0)
+			if (variant == &drv_data_exynos7885_cl0)
+				variant = &drv_data_exynos7885_cl1;
+			else if (variant == &drv_data_exynos850_cl0)
 				variant = &drv_data_exynos850_cl1;
 			else if (variant == &drv_data_exynos8855_cl0)
 				variant = &drv_data_exynos8855_cl1;
-- 
2.54.0

