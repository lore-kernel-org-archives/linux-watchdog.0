Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575832;
	b=bA2LheexY0Qk7T4OEomRRdW1jY3o8kkIl+PzZlCRNLtSu0TYMKNUn8Y8cQan00Czmb3d
	 LinuUmo/22xGAayrGcfh6N0bpbxh9Mm7twUBULe2yZNo2E8WGmxXyjzSAYCjfbWpquWt5
	 XEyhAZdP5BBo9zf23Ws/Vi98WhvQIfCnJ8chFf5X+mMpLApFPD/MbokkY0iHgDuNE8XLD
	 uTX0SHaoypkufdflEhioMecN42RLQg+IAGMypnEhqX8ZxbW9RHto/s+TYtUH9bhPIFZUp
	 4JgUA9UAxqKtqf9JGUb9optxK9Jy3WDoBeKgfPhmH4+NY+0FstRbzqJcdYSWS89GRrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575832;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5sMrpb7kcLV5k+/ZHZdCmdVLyhUi7OYj6Om/h8i8Lp4=;
	b=vOEAIQJFSGheY5XW2yZ7ACXSEJuxCCzLD/KsxPYPwN8R/C226LP60gNyl/I6q8AK9+hV
	 AdbL4WyB3CkBgjbJHUBHDsYALOhF5o8A4c8O6UVUVBexxS8IT6sjtz6jqRmrtSvxnol+B
	 8EdRAjNcLr07u1miDSoiRjizLqrw34H/UYszausndNcmCVfLso38LlwcIRkrV6VecfWMu
	 c9jY+5/6X1JBg9Gp3o5APWi9Z/vQdas8IH9mgUdjdrjFCgwbQ67lz9LAUTdb5hk10DFxf
	 CkfiGLjzp6XvbHErY/TkviXVJdAd+UVAnRn9gI5CaYv5WLSDNCd1FgBiaQZE++qwL6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oONr4uQq;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2638160A3818
	for <linux-watchdog@vger.kernel.org>; Tue, 29 Dec 2026 20:23:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2638160A3818
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oONr4uQq
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-5607159eb85so79692261cf.3
        for <linux-watchdog@vger.kernel.org>; Tue, 29 Dec 2026 12:23:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575831; x=1799180631; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5sMrpb7kcLV5k+/ZHZdCmdVLyhUi7OYj6Om/h8i8Lp4=;
        b=oONr4uQqfYZVy4d7GR5gGfT78NmeLxDyKhkvEeNSHyzrdffmdMra/TFdH9r/G7hrNI
         hmby7HnVIwGSlLEKVp6AntTjn14IiK+Spf7TFWmJBQhKE9J+HDh7dR/TBIngIQ6NrIPJ
         vyhkcGFwwl5jzuc+p4NL/lDziolpTjJH+/jPnI/BB3HFDVmxiVa16bsBHM5i6E08LxFb
         Ox6SigKXMsWlv/mWKJHetssRWgvXQf4R0wR+zvbwj2q+ekm/HUvygaMZaid+7+1SMTI9
         +5WWDuaeF0O6v7XPBfOq/ulFXQcGFUTfJ5sJBgHveo5DvvpuzxD3UxNbuNVWFcSCAybB
         I6zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575831; x=1799180631;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5sMrpb7kcLV5k+/ZHZdCmdVLyhUi7OYj6Om/h8i8Lp4=;
        b=FbGFGjuDibbUIkTo/ka0qlwVcAHEC5AA1OK26WPvhho3gF5qqTmS5JS+nXFElqZs2H
         UzVD0+Sm5uWC5hUAd3BAahzOmB61rPHPB2YxxMIc0Fsb6Ol5wcwHN6mXM+fYSa+QXZZ+
         DouP+PB1TPUFa+AFBE3pR3Z/7J55T6KPCDp9d+5O7yMAh09URjL4/PbaQsaR5aWRds/G
         145TJ51O0YRPjExHzsXj0J6ZueWtMaxWZQiBeQUWr16j/ERthEoe7z2U60w1u/ZRLrCG
         YPSm6Qh7FV8ylF5qsrPfHHbumqECMmJrMKSYODx1O3biBvr7K8ao45VK2i4OnJ53/PIA
         TR1Q==
X-Forwarded-Encrypted: i=1; AL+hErHvYsl2ZTmDwGtyV+OoZqXwLfIGVMYaD4yIOc2xbrn89AOK+jWNJ5GqpxXzifSrqmRaDOgNjzRWiAAzM97LSw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGYTbcB3yFC8G+EavdGDR/1JNkKTQ1YAgqVUcNqfI1u6nVEH6km
	yHnU24jME6PX47LXhVx+gf8GHucBR8Eiaf5JjqGTOMlmKDaUWVtlQxMH
X-Gm-Gg: AZFdTZdQ7Q3I/TziyAb++GeVoJnw005bXuVbsBkFfrNMxVrgbREjPLL3qgQGpuIhpav
	Q2o+V5/5XL9tj6i+4SHelt5BTNgsEQN+qi1fj+Zm82fB3l9QdBPQA9mWE07X+UgEBZJop+oW0X3
	Inb1bpvcDkc22OOPf9mzzrgNuRViZuSdo7/MoIOOLvmwHTk/IWRBd3g63V9pp5hPDkli3BYCD4V
	DESgmmUC2ifWo7svY/j6Y8KW0GN2DmlPEy7Gm0YarY5TwglwW7lGCwMTwPWquDFe099l9gBnfz3
	zzv5MKoNUuDi9SlV1RUM9ZxzdsKrPZZNyS6QzkDELg0EcdFr5pZwbAYs8keKXIGhKs1cqcS5ld9
	jsSFbjcswVfsZ7w15x12ngu9VhazOBqSp7sek1qooU1AVKFCHUx+EeUS/bZioT2/p0DCJ5e8oTi
	z6hIIf+JL07f67cYCm/KfRxYr5i1Xeg7kyEB2oYeKJDeq1Ukx2hBXdKKnkMdZ298vBvV+frAzu8
	QdPD+z/BVlkmwnuDvo9W5KqEjdsPBN++USFav74sVGZC99Ch/HFd3tKqQFM19lAHiTREjkFoA84
	UnIwGkNTFkRywSssgWgYf3b8ryxM3sW/OHZnbme7DpFsISw+eS4/yi0aCjv0+tdBQiAtQsyNOmm
	zp71b4uCSc8qwwbCECDRBmeB0quBOezJ5jkxbpFBo6n2VC8RWYY8hdfMwZU5j
X-Received: by 2002:ac8:5a03:0:b0:560:82f8:2a81 with SMTP id d75a77b69052e-5608f4e1933mr417237281cf.23.1798575831041;
        Tue, 29 Dec 2026 12:23:51 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5607c73cae7sm230888251cf.20.2026.12.29.12.23.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:23:50 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Chanwoo Choi <cw00.choi@samsung.com>
Cc: Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>,
	Arjun Talekar <arjun22talekar@gmail.com>,
	Trijal Saha <trijalsaha2012@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-watchdog@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 10/12] watchdog: s3c2410_wdt: Add support for gs301 and gs401
Date: Tue, 29 Dec 2026 15:19:53 -0500
Message-ID: <20261229201955.731569-11-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229201955.731569-1-trijalsaha2012@gmail.com>
References: <20261229201955.731569-1-trijalsaha2012@gmail.com>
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

The watchdogs of Google Tensor G3 (GS301) and Google Tensor G4 (GS401) are
like the ones of gs101, but CLUSTER1_NONCPU_OUT is at 0x1520 instead of
0x1420 and CLUSTER1_NONCPU_INT_EN is at 0x1544 instead of 0x1444. Bit 4 in
the OUT register of each cluster enables the counter of that cluster.

Tested-by: Arjun Talekar <arjun22talekar@gmail.com> # Google Pixel 8, Tensor G3 (gs301)
Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 drivers/watchdog/s3c2410_wdt.c | 37 +++++++++++++++++++++++++++++++++-
 1 file changed, 36 insertions(+), 1 deletion(-)

diff --git a/drivers/watchdog/s3c2410_wdt.c b/drivers/watchdog/s3c2410_wdt.c
index 7053963fb0ac..10221b469ec3 100644
--- a/drivers/watchdog/s3c2410_wdt.c
+++ b/drivers/watchdog/s3c2410_wdt.c
@@ -85,6 +85,10 @@
 #define GS_CLUSTER2_NONCPU_INT_EN		0x1644
 #define GS_RST_STAT_REG_OFFSET			0x3B44
 
+#define GS301_CLUSTER1_NONCPU_OUT		0x1520
+#define GS301_CLUSTER1_NONCPU_INT_EN		0x1544
+#define GS301_CLUSTER_CNT_EN_BIT			4
+
 #define EXYNOS990_CLUSTER2_NONCPU_OUT		0x1620
 #define EXYNOS990_CLUSTER2_NONCPU_INT_EN	0x1644
 #define EXYNOS990_CLUSTER2_WDTRESET_BIT		23
@@ -359,6 +363,32 @@ static const struct s3c2410_wdt_variant drv_data_gs101_cl1 = {
 		  QUIRK_HAS_DBGACK_BIT,
 };
 
+static const struct s3c2410_wdt_variant drv_data_gs301_cl0 = {
+	.mask_reset_reg = GS_CLUSTER0_NONCPU_INT_EN,
+	.mask_bit = 2,
+	.mask_reset_inv = true,
+	.rst_stat_reg = GS_RST_STAT_REG_OFFSET,
+	.rst_stat_bit = 0,
+	.cnt_en_reg = GS_CLUSTER0_NONCPU_OUT,
+	.cnt_en_bit = GS301_CLUSTER_CNT_EN_BIT,
+	.quirks = QUIRK_HAS_PMU_RST_STAT | QUIRK_HAS_PMU_MASK_RESET |
+		  QUIRK_HAS_PMU_CNT_EN | QUIRK_HAS_WTCLRINT_REG |
+		  QUIRK_HAS_DBGACK_BIT,
+};
+
+static const struct s3c2410_wdt_variant drv_data_gs301_cl1 = {
+	.mask_reset_reg = GS301_CLUSTER1_NONCPU_INT_EN,
+	.mask_bit = 2,
+	.mask_reset_inv = true,
+	.rst_stat_reg = GS_RST_STAT_REG_OFFSET,
+	.rst_stat_bit = 1,
+	.cnt_en_reg = GS301_CLUSTER1_NONCPU_OUT,
+	.cnt_en_bit = GS301_CLUSTER_CNT_EN_BIT,
+	.quirks = QUIRK_HAS_PMU_RST_STAT | QUIRK_HAS_PMU_MASK_RESET |
+		  QUIRK_HAS_PMU_CNT_EN | QUIRK_HAS_WTCLRINT_REG |
+		  QUIRK_HAS_DBGACK_BIT,
+};
+
 static const struct s3c2410_wdt_variant drv_data_exynosautov920_cl0 = {
 	.mask_reset_reg = EXYNOSAUTOV920_CLUSTER0_NONCPU_INT_EN,
 	.mask_bit = 2,
@@ -388,6 +418,8 @@ static const struct s3c2410_wdt_variant drv_data_exynosautov920_cl1 = {
 static const struct of_device_id s3c2410_wdt_match[] = {
 	{ .compatible = "google,gs101-wdt",
 	  .data = &drv_data_gs101_cl0 },
+	{ .compatible = "google,gs301-wdt",
+	  .data = &drv_data_gs301_cl0 },
 	{ .compatible = "samsung,s3c6410-wdt",
 	  .data = &drv_data_s3c6410 },
 	{ .compatible = "samsung,exynos5250-wdt",
@@ -720,10 +752,11 @@ s3c2410_get_wdt_drv_data(struct platform_device *pdev, struct s3c2410_wdt *wdt)
 			   platform_get_device_id(pdev)->driver_data;
 	}
 
-	/* Choose Exynos850/ExynosAutov9 driver data w.r.t. cluster index */
+	/* Choose the driver data by the cluster index */
 	if (variant == &drv_data_exynos850_cl0 ||
 	    variant == &drv_data_exynosautov9_cl0 ||
 	    variant == &drv_data_gs101_cl0 ||
+	    variant == &drv_data_gs301_cl0 ||
 	    variant == &drv_data_exynosautov920_cl0 ||
 	    variant == &drv_data_exynos990_cl0) {
 		u32 index;
@@ -744,6 +777,8 @@ s3c2410_get_wdt_drv_data(struct platform_device *pdev, struct s3c2410_wdt *wdt)
 				variant = &drv_data_exynosautov9_cl1;
 			else if (variant == &drv_data_gs101_cl0)
 				variant = &drv_data_gs101_cl1;
+			else if (variant == &drv_data_gs301_cl0)
+				variant = &drv_data_gs301_cl1;
 			else if (variant == &drv_data_exynosautov920_cl0)
 				variant = &drv_data_exynosautov920_cl1;
 			break;
-- 
2.98.0

