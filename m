Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575825;
	b=bAM2AyXSHxHbzJ9SwLe+p+nZV7NLjfvnnGRjYObLpLE9xYHRtaXKkf3iX3q8hjR7RUPv
	 1UhaC2Bnb8A2gN7mtve7/GBmCVNIiCKn7LmAhgO7/tp/n1Y1XwwqAYiVhoOotqwRTorLv
	 gC9E4Xx3ngJfIvY7ra4qAoyqdZeGdgDOChHLUG5cijOk04Gw3CTaDFxu9uWm/WFpEZs/E
	 PZxwA00ktmxGtXTjOwPb1BRp1y5i1ZgRAe7GYgl16xgG6LM2sr1iY4Iy2/KL0nXnUyiO8
	 Xf9tlktt8amc9PTXtujxrJ0mg1VFPKJTFujo1eD92HTh/YEuaAIfcSeF0ZLyyDpMnjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575825;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ETuYZ5ACTMhYDrJjxadrLn9txfeDUpvBRJ7bjN/TCBc=;
	b=fKGgxgcQ2jhIYaOry8fHmxU/NqeYB7q5lOxPddjoTd/T2LUIuHChPHMmAn8S7vP9rH/X
	 xlRvH9ot7D6k7S82W2ZOEwsjvLEuaaFm+SIHavsP70rkO/unwc5jzO95jeqRkQl+vBz9l
	 NrDVH1sxPR+RMiSRNWOj8IOmQk0wPSd5g2wjJdCXDEt9ss3pL5Y7tEWsSwPSTaABVaj0u
	 LEIslJmAnZYPCM2hGtSmbLcX4tCuOlzUw9qwZfoHgFfxdtOfP5Zwp57/6AuTdy0598OVQ
	 Yt/VsKgsdxZ9rpYKtxL/IU+ABMqYJG7gCk/AkXNuol7TuSi4h5SwMu9v+Zx9UsAt5lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pqw0lVyF;
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1D7960A2629
	for <linux-watchdog@vger.kernel.org>; Tue, 29 Dec 2026 20:23:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1D7960A2629
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pqw0lVyF
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-5607935b21cso86213971cf.1
        for <linux-watchdog@vger.kernel.org>; Tue, 29 Dec 2026 12:23:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575822; x=1799180622; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ETuYZ5ACTMhYDrJjxadrLn9txfeDUpvBRJ7bjN/TCBc=;
        b=pqw0lVyFlIO6+PjryN991UJzmRz2gfw223mSKDPoRCaLttmCzGENC2qSnyiSwRVRg7
         +wz1zz3JsJ+uDWjyHqFkVNNfOz0WVtPHqfVqcDJ13RQZjWq4XLELnmjaIL0viVWD5ZZj
         9nbhvXrAEDEzQ85jRCFdJ/Q0niWdiVjRkUDUMU+9+a6oXxG/k3XrQaRTVBcheTQTPTyi
         3Dmr8ho8iqpOMWIvQx5/TfSwqYSrePDnR2VITL/w1GsbnSNdDF4SU33rjjAKo8OaVwm4
         GSuYBH7DEHhVZp7vQzs2Codr6YXnsvAzTtao6idOtJpJ9/+YvKZ973gh0UuGILgmM+6o
         PLIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575822; x=1799180622;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ETuYZ5ACTMhYDrJjxadrLn9txfeDUpvBRJ7bjN/TCBc=;
        b=pmZgV61/81s0blUjzsaj3Qg5okIb4KgpErx61KURyvqRnEnDe0G78PHV59rWgdX6Jx
         s0qnvo1CjnWdLm9mbf7TFEbJXCo0zw/rAbOwyw7Lve2Rj3j0qYUPuYDgxeCVB1iFNWZ4
         JQ/rvsmbvD+vniLPDsTM0S7XE0MOFGWiGN871gXr27dSyqH+ctxPqPe9tVAwddyCS8IM
         Y+v3NngvsW+PQ5lXXfmMlFYzEwFvvPbimmvsjlKVnRwyuX9eTGgYUOkx0uaOVPGdnLQn
         etGSoqOrYEaGBSjXV1ArMEmnKGJ7ivuMTbpNvShcbG4DtaH7MroTkY0O52zYkmoHbtvL
         LmQg==
X-Forwarded-Encrypted: i=1; AL+hErEKo48klsQ2pGqMLCLOe5nUcBuXOhQgJ6QS4siWR8JXnAx7lkzhFaemiZfKRBGL5UzEn6qx8WcpMTxVkFZT/A==@vger.kernel.org
X-Gm-Message-State: AB4q+uHUrK+Q3P2VUlBlbXNKRyYHRhCEBTQJaxV9GvfzwyMHx+cXF56b
	UFl+MNy/R+7zjUDB1ow/ZFjelk3BovmXh0v8W+1DlN8+tTNzRc3U24Bm
X-Gm-Gg: AZFdTZd93U8Hak3r6fzSMlhI77LCWP+mQu89CcoDHdJZ/AyX3yag11TvireQ8BsOrVd
	NNfsC1qWi0sJwZtixhvloa2pnJpSX6FwMTyEwXnkZZKIABM8sPMISEI5c1PuBYl9cG2MNw2qO5o
	9VLxVQbnbh8C/smPRw7+H0LK7afwcEy+hn4nIbLqh4VhxUKN2KvZgeJ8lw252FSwl8IMWd3Fz5j
	0PLmLhuXruIIJmPGUz1pZO44XlIxBszS+/W7bvoxLLTU+h62DbyxTw+JW+0pB8lhCvfFTW6p0on
	w49d4+/CJ6daudaLdY+eK+qFRqaiq+sK8j0eoYhGq1fYwCZeIQwAB41ifYzYmO0/VbkaofeFUOV
	hB7hRjg1mkOA8yx8QiVMr/mpYeMGbW6Y7H+LqR4FRKc6VH6dSbv0LZ/Ga+gF7SHtzj/Oc5FlpVB
	NwGUyJWtTpVEH5qR6q4aLe+x26iBb1YOQXKRqq34D4ry+ecvkt6NjZ2uURALNOLqtlS1i5K81uN
	12VMHS95QuYuddsLqA/6b3UIyL3/a88wM9qKgKD/B1lzf5sM0HlrOnnijuFLSoAY8v/QRtSWRHn
	CP6F9yCEGLHVYjpMCxQRf8ieg8zW0j/ySpdIXuJMA345r3J35KoA/imnDtjas2ERSI6j8XHgGEs
	DMiU8/FgttbWVkkKZSBmZSPcsN2uhXJnI9wY2sGYuI9IoyvjT4Xu5uSJEVDh7
X-Received: by 2002:a05:622a:e39c:10b0:55d:34f7:3d19 with SMTP id d75a77b69052e-5608f48d9d4mr308104131cf.56.1798575821834;
        Tue, 29 Dec 2026 12:23:41 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5607c73cae7sm230888251cf.20.2026.12.29.12.23.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:23:41 -0800 (PST)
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
Subject: [PATCH 06/12] clk: samsung: gs301: Add CMU_TOP support
Date: Tue, 29 Dec 2026 15:19:49 -0500
Message-ID: <20261229201955.731569-7-trijalsaha2012@gmail.com>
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

Add a clock driver for Google Tensor G3 (GS301) and Google Tensor G4
(GS401). The controllers in this series have the same registers on both.
Register the TOP PLLs and clock outputs before the CMUs that use them. Get
the oscillator from the device tree input and use automatic gating.

Save and restore the Q-channel, clock output, controller option and HCHGEN
registers in system sleep, like the vendor's kernel does. The PLLs, muxes,
dividers and gates keep their settings, or firmware manages them.

Tested-by: Arjun Talekar <arjun22talekar@gmail.com> # Google Pixel 8, Tensor G3 (gs301)
Co-developed-by: Marcus Ramberg <marcus@means.no>
Signed-off-by: Marcus Ramberg <marcus@means.no>
Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 MAINTAINERS                            |    1 +
 drivers/clk/samsung/Makefile           |    1 +
 drivers/clk/samsung/clk-exynos-arm64.h |    2 +
 drivers/clk/samsung/clk-gs301.c        | 1401 ++++++++++++++++++++++++
 4 files changed, 1405 insertions(+)
 create mode 100644 drivers/clk/samsung/clk-gs301.c

diff --git a/MAINTAINERS b/MAINTAINERS
index a130677314f8..ec5826ce2787 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -11432,6 +11432,7 @@ F:	Documentation/devicetree/bindings/usb/google,lga-dwc3.yaml
 F:	arch/arm64/boot/dts/exynos/google/
 F:	arch/arm64/boot/dts/google/
 F:	drivers/clk/samsung/clk-gs101.c
+F:	drivers/clk/samsung/clk-gs301.c
 F:	drivers/phy/phy-google-usb.c
 F:	drivers/soc/samsung/gs101-pmu.c
 F:	drivers/phy/samsung/phy-gs101-ufs.c
diff --git a/drivers/clk/samsung/Makefile b/drivers/clk/samsung/Makefile
index b3e994bd525d..115e4a9f9b83 100644
--- a/drivers/clk/samsung/Makefile
+++ b/drivers/clk/samsung/Makefile
@@ -30,6 +30,7 @@ obj-$(CONFIG_EXYNOS_ARM64_COMMON_CLK)	+= clk-exynos990.o
 obj-$(CONFIG_EXYNOS_ARM64_COMMON_CLK)	+= clk-exynosautov9.o
 obj-$(CONFIG_EXYNOS_ARM64_COMMON_CLK)	+= clk-exynosautov920.o
 obj-$(CONFIG_EXYNOS_ARM64_COMMON_CLK)	+= clk-gs101.o
+obj-$(CONFIG_EXYNOS_ARM64_COMMON_CLK)	+= clk-gs301.o
 obj-$(CONFIG_EXYNOS_ACPM_CLK)		+= clk-acpm.o
 obj-$(CONFIG_S3C64XX_COMMON_CLK)	+= clk-s3c64xx.o
 obj-$(CONFIG_S5PV210_COMMON_CLK)	+= clk-s5pv210.o clk-s5pv210-audss.o
diff --git a/drivers/clk/samsung/clk-exynos-arm64.h b/drivers/clk/samsung/clk-exynos-arm64.h
index 969979e714bc..f9de94372070 100644
--- a/drivers/clk/samsung/clk-exynos-arm64.h
+++ b/drivers/clk/samsung/clk-exynos-arm64.h
@@ -14,6 +14,8 @@
 
 #include "clk.h"
 
+struct platform_device;
+
 void exynos_arm64_register_cmu(struct device *dev,
 		struct device_node *np, const struct samsung_cmu_info *cmu);
 int exynos_arm64_register_cmu_pm(struct platform_device *pdev, bool set_manual);
diff --git a/drivers/clk/samsung/clk-gs301.c b/drivers/clk/samsung/clk-gs301.c
new file mode 100644
index 000000000000..18b20a055200
--- /dev/null
+++ b/drivers/clk/samsung/clk-gs301.c
@@ -0,0 +1,1401 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Common Clock Framework support for Google GS301 (Tensor G3) and GS401
+ * (Tensor G4).
+ *
+ * Copyright (C) 2025-2026 Trijal Saha <trijalsaha2012@gmail.com>
+ * Copyright (C) 2026 Luka Gejak <luka.gejak@linux.dev>
+ */
+
+#include <linux/clk-provider.h>
+#include <linux/of.h>
+
+#include <dt-bindings/clock/google,gs301.h>
+
+#include "clk.h"
+#include "clk-exynos-arm64.h"
+#include "clk-pll.h"
+
+#define CLKS_NR_TOP	(CLK_GOUT_CMU_TPU_TPUCTL + 1)
+
+#define GS301_GATE_DBG_OFFSET	0x4000
+
+#define TOP_OSCCLK		"gs301_top_oscclk"
+
+/* Register offset definitions for CMU_TOP (0x26040000) */
+#define PLL_LOCKTIME_PLL_LF_MIF				0x0000
+#define PLL_LOCKTIME_PLL_SHARED0			0x0004
+#define PLL_LOCKTIME_PLL_SHARED1			0x0008
+#define PLL_LOCKTIME_PLL_SHARED2			0x000c
+#define PLL_LOCKTIME_PLL_SHARED3			0x0010
+#define PLL_LOCKTIME_PLL_SPARE				0x0014
+#define PLL_CON3_PLL_LF_MIF				0x010c
+#define PLL_CON0_PLL_SHARED0				0x0140
+#define PLL_CON3_PLL_SHARED0				0x014c
+#define PLL_CON0_PLL_SHARED1				0x0180
+#define PLL_CON3_PLL_SHARED1				0x018c
+#define PLL_CON0_PLL_SHARED2				0x01c0
+#define PLL_CON3_PLL_SHARED2				0x01cc
+#define PLL_CON0_PLL_SHARED3				0x0200
+#define PLL_CON3_PLL_SHARED3				0x020c
+#define PLL_CON0_PLL_SPARE				0x0240
+#define PLL_CON3_PLL_SPARE				0x024c
+#define CMU_CMU_TOP_CONTROLLER_OPTION			0x0800
+#define CLKOUT_CON_BLK_CMU_CMU_TOP_CLKOUT0		0x0810
+#define CMU_HCHGEN_CLKMUX				0x0850
+#define CLK_CON_MUX_MUX_CLKCMU_AUR_AUR			0x1000
+#define CLK_CON_MUX_MUX_CLKCMU_AUR_AURCTL		0x1004
+#define CLK_CON_MUX_MUX_CLKCMU_AUR_NOC			0x1008
+#define CLK_CON_MUX_MUX_CLKCMU_BW_NOC			0x100c
+#define CLK_CON_MUX_MUX_CLKCMU_CIS_CLK0			0x1010
+#define CLK_CON_MUX_MUX_CLKCMU_CIS_CLK1			0x1014
+#define CLK_CON_MUX_MUX_CLKCMU_CIS_CLK2			0x1018
+#define CLK_CON_MUX_MUX_CLKCMU_CIS_CLK3			0x101c
+#define CLK_CON_MUX_MUX_CLKCMU_CIS_CLK4			0x1020
+#define CLK_CON_MUX_MUX_CLKCMU_CIS_CLK5			0x1024
+#define CLK_CON_MUX_MUX_CLKCMU_CIS_CLK6			0x1028
+#define CLK_CON_MUX_MUX_CLKCMU_CIS_CLK7			0x102c
+#define CLK_CON_MUX_MUX_CLKCMU_CMU_BOOST		0x1030
+#define CLK_CON_MUX_MUX_CLKCMU_CMU_BOOST_OPTION1	0x1034
+#define CLK_CON_MUX_MUX_CLKCMU_CPUCL0_BCI_SWITCH	0x1038
+#define CLK_CON_MUX_MUX_CLKCMU_CPUCL0_CPU_SWITCH	0x103c
+#define CLK_CON_MUX_MUX_CLKCMU_CPUCL0_DBG		0x1040
+#define CLK_CON_MUX_MUX_CLKCMU_CPUCL0_DSU_SWITCH	0x1044
+#define CLK_CON_MUX_MUX_CLKCMU_CPUCL1_SWITCH		0x1048
+#define CLK_CON_MUX_MUX_CLKCMU_CPUCL2_SWITCH		0x104c
+#define CLK_CON_MUX_MUX_CLKCMU_DPUB_DSIM		0x1050
+#define CLK_CON_MUX_MUX_CLKCMU_DPUB_NOC			0x1054
+#define CLK_CON_MUX_MUX_CLKCMU_DPUF0_NOC		0x1058
+#define CLK_CON_MUX_MUX_CLKCMU_DPUF1_NOC		0x105c
+#define CLK_CON_MUX_MUX_CLKCMU_EH_NOC			0x1060
+#define CLK_CON_MUX_MUX_CLKCMU_G2D_G2D			0x1064
+#define CLK_CON_MUX_MUX_CLKCMU_G2D_JPEG			0x1068
+#define CLK_CON_MUX_MUX_CLKCMU_G3D_GLB			0x106c
+#define CLK_CON_MUX_MUX_CLKCMU_G3D_NOCD			0x1070
+#define CLK_CON_MUX_MUX_CLKCMU_G3D_SWITCH		0x1074
+#define CLK_CON_MUX_MUX_CLKCMU_G3D_TRACE		0x1078
+#define CLK_CON_MUX_MUX_CLKCMU_GDC_GDC0			0x107c
+#define CLK_CON_MUX_MUX_CLKCMU_GDC_GDC1			0x1080
+#define CLK_CON_MUX_MUX_CLKCMU_GDC_LME			0x1084
+#define CLK_CON_MUX_MUX_CLKCMU_GSE_NOC			0x1088
+#define CLK_CON_MUX_MUX_CLKCMU_HSI0_DPGTC		0x108c
+#define CLK_CON_MUX_MUX_CLKCMU_HSI0_DPOSC		0x1090
+#define CLK_CON_MUX_MUX_CLKCMU_HSI0_NOC			0x1094
+#define CLK_CON_MUX_MUX_CLKCMU_HSI0_PERI		0x1098
+#define CLK_CON_MUX_MUX_CLKCMU_HSI0_USB32DRD		0x109c
+#define CLK_CON_MUX_MUX_CLKCMU_HSI0_USBDPDBG		0x10a0
+#define CLK_CON_MUX_MUX_CLKCMU_HSI1_NOC			0x10a4
+#define CLK_CON_MUX_MUX_CLKCMU_HSI1_PCIE		0x10a8
+#define CLK_CON_MUX_MUX_CLKCMU_HSI2_MMC_CARD		0x10ac
+#define CLK_CON_MUX_MUX_CLKCMU_HSI2_NOC			0x10b0
+#define CLK_CON_MUX_MUX_CLKCMU_HSI2_PCIE		0x10b4
+#define CLK_CON_MUX_MUX_CLKCMU_HSI2_UFS_EMBD		0x10b8
+#define CLK_CON_MUX_MUX_CLKCMU_ISPFE_NOC		0x10bc
+#define CLK_CON_MUX_MUX_CLKCMU_MCSC_NOC			0x10c0
+#define CLK_CON_MUX_MUX_CLKCMU_MFC_MFC			0x10c4
+#define CLK_CON_MUX_MUX_CLKCMU_MIF_NOCP			0x10c8
+#define CLK_CON_MUX_MUX_CLKCMU_MIF_SWITCH		0x10cc
+#define CLK_CON_MUX_MUX_CLKCMU_MISC_NOC			0x10d0
+#define CLK_CON_MUX_MUX_CLKCMU_MISC_SC			0x10d4
+#define CLK_CON_MUX_MUX_CLKCMU_NOCL0_NOC		0x10d8
+#define CLK_CON_MUX_MUX_CLKCMU_NOCL1A_NOC		0x10dc
+#define CLK_CON_MUX_MUX_CLKCMU_NOCL1B_NOC		0x10e0
+#define CLK_CON_MUX_MUX_CLKCMU_NOCL2AA_NOC		0x10e4
+#define CLK_CON_MUX_MUX_CLKCMU_NOCL2AB_NOC		0x10e8
+#define CLK_CON_MUX_MUX_CLKCMU_PERIC0_IP		0x10ec
+#define CLK_CON_MUX_MUX_CLKCMU_PERIC0_NOC		0x10f0
+#define CLK_CON_MUX_MUX_CLKCMU_PERIC1_IP		0x10f4
+#define CLK_CON_MUX_MUX_CLKCMU_PERIC1_NOC		0x10f8
+#define CLK_CON_MUX_MUX_CLKCMU_RGBP_MCFP		0x10fc
+#define CLK_CON_MUX_MUX_CLKCMU_RGBP_RGBP		0x1100
+#define CLK_CON_MUX_MUX_CLKCMU_TNR_ALIGN		0x1104
+#define CLK_CON_MUX_MUX_CLKCMU_TNR_MERGE		0x1108
+#define CLK_CON_MUX_MUX_CLKCMU_TOP_BOOST_OPTION1	0x110c
+#define CLK_CON_MUX_MUX_CLKCMU_TOP_CMUREF		0x1110
+#define CLK_CON_MUX_MUX_CLKCMU_TPU_NOC			0x1114
+#define CLK_CON_MUX_MUX_CLKCMU_TPU_TPU			0x1118
+#define CLK_CON_MUX_MUX_CLKCMU_TPU_TPUCTL		0x111c
+#define CLK_CON_MUX_MUX_CLKCMU_YUVP_NOC			0x1120
+#define CLK_CON_MUX_MUX_CMU_CMUREF			0x1124
+#define CLK_CON_DIV_CLKCMU_AUR_AUR			0x1800
+#define CLK_CON_DIV_CLKCMU_AUR_AURCTL			0x1804
+#define CLK_CON_DIV_CLKCMU_AUR_NOC			0x1808
+#define CLK_CON_DIV_CLKCMU_BW_NOC			0x180c
+#define CLK_CON_DIV_CLKCMU_CIS_CLK0			0x1810
+#define CLK_CON_DIV_CLKCMU_CIS_CLK1			0x1814
+#define CLK_CON_DIV_CLKCMU_CIS_CLK2			0x1818
+#define CLK_CON_DIV_CLKCMU_CIS_CLK3			0x181c
+#define CLK_CON_DIV_CLKCMU_CIS_CLK4			0x1820
+#define CLK_CON_DIV_CLKCMU_CIS_CLK5			0x1824
+#define CLK_CON_DIV_CLKCMU_CIS_CLK6			0x1828
+#define CLK_CON_DIV_CLKCMU_CIS_CLK7			0x182c
+#define CLK_CON_DIV_CLKCMU_CPUCL0_BCI_SWITCH		0x1830
+#define CLK_CON_DIV_CLKCMU_CPUCL0_CPU_SWITCH		0x1834
+#define CLK_CON_DIV_CLKCMU_CPUCL0_DBG			0x1838
+#define CLK_CON_DIV_CLKCMU_CPUCL0_DSU_SWITCH		0x183c
+#define CLK_CON_DIV_CLKCMU_CPUCL1_SWITCH		0x1840
+#define CLK_CON_DIV_CLKCMU_CPUCL2_SWITCH		0x1844
+#define CLK_CON_DIV_CLKCMU_DPUB_DSIM			0x1848
+#define CLK_CON_DIV_CLKCMU_DPUB_NOC			0x184c
+#define CLK_CON_DIV_CLKCMU_DPUF0_NOC			0x1850
+#define CLK_CON_DIV_CLKCMU_DPUF1_NOC			0x1854
+#define CLK_CON_DIV_CLKCMU_EH_NOC			0x1858
+#define CLK_CON_DIV_CLKCMU_G2D_G2D			0x185c
+#define CLK_CON_DIV_CLKCMU_G2D_JPEG			0x1860
+#define CLK_CON_DIV_CLKCMU_G3D_GLB			0x1864
+#define CLK_CON_DIV_CLKCMU_G3D_NOCD			0x1868
+#define CLK_CON_DIV_CLKCMU_G3D_SWITCH			0x186c
+#define CLK_CON_DIV_CLKCMU_G3D_TRACE			0x1870
+#define CLK_CON_DIV_CLKCMU_GDC_GDC0			0x1874
+#define CLK_CON_DIV_CLKCMU_GDC_GDC1			0x1878
+#define CLK_CON_DIV_CLKCMU_GDC_LME			0x187c
+#define CLK_CON_DIV_CLKCMU_GSE_NOC			0x1880
+#define CLK_CON_DIV_CLKCMU_HSI0_DPGTC			0x1884
+#define CLK_CON_DIV_CLKCMU_HSI0_DPOSC			0x1888
+#define CLK_CON_DIV_CLKCMU_HSI0_NOC			0x188c
+#define CLK_CON_DIV_CLKCMU_HSI0_PERI			0x1890
+#define CLK_CON_DIV_CLKCMU_HSI0_USB32DRD		0x1894
+#define CLK_CON_DIV_CLKCMU_HSI1_NOC			0x189c
+#define CLK_CON_DIV_CLKCMU_HSI1_PCIE			0x18a0
+#define CLK_CON_DIV_CLKCMU_HSI2_MMC_CARD		0x18a4
+#define CLK_CON_DIV_CLKCMU_HSI2_NOC			0x18a8
+#define CLK_CON_DIV_CLKCMU_HSI2_PCIE			0x18ac
+#define CLK_CON_DIV_CLKCMU_HSI2_UFS_EMBD		0x18b0
+#define CLK_CON_DIV_CLKCMU_ISPFE_NOC			0x18b4
+#define CLK_CON_DIV_CLKCMU_MCSC_NOC			0x18b8
+#define CLK_CON_DIV_CLKCMU_MFC_MFC			0x18bc
+#define CLK_CON_DIV_CLKCMU_MIF_NOCP			0x18c0
+#define CLK_CON_DIV_CLKCMU_MISC_NOC			0x18c4
+#define CLK_CON_DIV_CLKCMU_MISC_SC			0x18c8
+#define CLK_CON_DIV_CLKCMU_NOCL0_NOC			0x18cc
+#define CLK_CON_DIV_CLKCMU_NOCL1A_NOC			0x18d0
+#define CLK_CON_DIV_CLKCMU_NOCL1B_NOC			0x18d4
+#define CLK_CON_DIV_CLKCMU_NOCL2AA_NOC			0x18d8
+#define CLK_CON_DIV_CLKCMU_NOCL2AB_NOC			0x18dc
+#define CLK_CON_DIV_CLKCMU_PERIC0_IP			0x18e4
+#define CLK_CON_DIV_CLKCMU_PERIC0_NOC			0x18e8
+#define CLK_CON_DIV_CLKCMU_PERIC1_IP			0x18ec
+#define CLK_CON_DIV_CLKCMU_PERIC1_NOC			0x18f0
+#define CLK_CON_DIV_CLKCMU_RGBP_MCFP			0x18f4
+#define CLK_CON_DIV_CLKCMU_RGBP_RGBP			0x18f8
+#define CLK_CON_DIV_CLKCMU_TNR_ALIGN			0x18fc
+#define CLK_CON_DIV_CLKCMU_TNR_MERGE			0x1900
+#define CLK_CON_DIV_CLKCMU_TPU_NOC			0x1904
+#define CLK_CON_DIV_CLKCMU_TPU_TPU			0x1908
+#define CLK_CON_DIV_CLKCMU_TPU_TPUCTL			0x190c
+#define CLK_CON_DIV_CLKCMU_YUVP_NOC			0x1910
+#define CLK_CON_DIV_DIV_CLKCMU_CMU_BOOST		0x1914
+#define CLK_CON_DIV_DIV_CLK_CMU_CMUREF			0x1918
+#define CLK_CON_DIV_PLL_SHARED0_DIV5			0x191c
+#define CLK_CON_GAT_CLKCMU_CPUCL0_BOOST			0x2000
+#define CLK_CON_GAT_CLKCMU_CPUCL1_BOOST			0x2004
+#define CLK_CON_GAT_CLKCMU_CPUCL2_BOOST			0x2008
+#define CLK_CON_GAT_CLKCMU_MIF_BOOST			0x200c
+#define CLK_CON_GAT_CLKCMU_MIF_SWITCH			0x2010
+#define CLK_CON_GAT_CLKCMU_NOCL0_BOOST			0x2014
+#define CLK_CON_GAT_CLKCMU_NOCL1A_BOOST			0x2018
+#define CLK_CON_GAT_CLKCMU_NOCL1B_BOOST			0x201c
+#define CLK_CON_GAT_CLKCMU_NOCL2AA_BOOST		0x2020
+#define CLK_CON_GAT_CLKCMU_NOCL2AB_BOOST		0x2024
+#define CLK_CON_GAT_GATE_CLKCMU_AUR_AUR			0x2028
+#define CLK_CON_GAT_GATE_CLKCMU_AUR_AURCTL		0x202c
+#define CLK_CON_GAT_GATE_CLKCMU_AUR_NOC			0x2030
+#define CLK_CON_GAT_GATE_CLKCMU_BW_NOC			0x2034
+#define CLK_CON_GAT_GATE_CLKCMU_CIS_CLK0		0x2038
+#define CLK_CON_GAT_GATE_CLKCMU_CIS_CLK1		0x203c
+#define CLK_CON_GAT_GATE_CLKCMU_CIS_CLK2		0x2040
+#define CLK_CON_GAT_GATE_CLKCMU_CIS_CLK3		0x2044
+#define CLK_CON_GAT_GATE_CLKCMU_CIS_CLK4		0x2048
+#define CLK_CON_GAT_GATE_CLKCMU_CIS_CLK5		0x204c
+#define CLK_CON_GAT_GATE_CLKCMU_CIS_CLK6		0x2050
+#define CLK_CON_GAT_GATE_CLKCMU_CIS_CLK7		0x2054
+#define CLK_CON_GAT_GATE_CLKCMU_CMU_BOOST		0x2058
+#define CLK_CON_GAT_GATE_CLKCMU_CPUCL0_BCI_SWITCH	0x205c
+#define CLK_CON_GAT_GATE_CLKCMU_CPUCL0_CPU_SWITCH	0x2060
+#define CLK_CON_GAT_GATE_CLKCMU_CPUCL0_DBG_NOC		0x2064
+#define CLK_CON_GAT_GATE_CLKCMU_CPUCL0_DSU_SWITCH	0x2068
+#define CLK_CON_GAT_GATE_CLKCMU_CPUCL1_SWITCH		0x206c
+#define CLK_CON_GAT_GATE_CLKCMU_CPUCL2_SWITCH		0x2070
+#define CLK_CON_GAT_GATE_CLKCMU_DNS_NOC			0x2074
+#define CLK_CON_GAT_GATE_CLKCMU_DPUB_DSIM		0x2078
+#define CLK_CON_GAT_GATE_CLKCMU_DPUB_NOC		0x207c
+#define CLK_CON_GAT_GATE_CLKCMU_DPUF0_NOC		0x2080
+#define CLK_CON_GAT_GATE_CLKCMU_DPUF1_NOC		0x2084
+#define CLK_CON_GAT_GATE_CLKCMU_EH_NOC			0x2088
+#define CLK_CON_GAT_GATE_CLKCMU_G2D_G2D			0x208c
+#define CLK_CON_GAT_GATE_CLKCMU_G2D_JPEG		0x2090
+#define CLK_CON_GAT_GATE_CLKCMU_G3D_GLB			0x2094
+#define CLK_CON_GAT_GATE_CLKCMU_G3D_NOCD		0x2098
+#define CLK_CON_GAT_GATE_CLKCMU_G3D_SWITCH		0x209c
+#define CLK_CON_GAT_GATE_CLKCMU_G3D_TRACE		0x20a0
+#define CLK_CON_GAT_GATE_CLKCMU_GDC_GDC0		0x20a4
+#define CLK_CON_GAT_GATE_CLKCMU_GDC_GDC1		0x20a8
+#define CLK_CON_GAT_GATE_CLKCMU_GDC_LME			0x20ac
+#define CLK_CON_GAT_GATE_CLKCMU_GSE_NOC			0x20b0
+#define CLK_CON_GAT_GATE_CLKCMU_HSI0_DPGTC		0x20b4
+#define CLK_CON_GAT_GATE_CLKCMU_HSI0_DPOSC		0x20b8
+#define CLK_CON_GAT_GATE_CLKCMU_HSI0_NOC		0x20bc
+#define CLK_CON_GAT_GATE_CLKCMU_HSI0_PERI		0x20c0
+#define CLK_CON_GAT_GATE_CLKCMU_HSI0_USB32DRD		0x20c4
+#define CLK_CON_GAT_GATE_CLKCMU_HSI0_USBDPDBG		0x20c8
+#define CLK_CON_GAT_GATE_CLKCMU_HSI1_NOC		0x20cc
+#define CLK_CON_GAT_GATE_CLKCMU_HSI1_PCIE		0x20d0
+#define CLK_CON_GAT_GATE_CLKCMU_HSI2_MMCCARD		0x20d4
+#define CLK_CON_GAT_GATE_CLKCMU_HSI2_NOC		0x20d8
+#define CLK_CON_GAT_GATE_CLKCMU_HSI2_PCIE		0x20dc
+#define CLK_CON_GAT_GATE_CLKCMU_HSI2_UFS_EMBD		0x20e0
+#define CLK_CON_GAT_GATE_CLKCMU_ISPFE_NOC		0x20e4
+#define CLK_CON_GAT_GATE_CLKCMU_MCSC_NOC		0x20e8
+#define CLK_CON_GAT_GATE_CLKCMU_MFC_MFC			0x20ec
+#define CLK_CON_GAT_GATE_CLKCMU_MIF_NOCP		0x20f0
+#define CLK_CON_GAT_GATE_CLKCMU_MISC_NOC		0x20f4
+#define CLK_CON_GAT_GATE_CLKCMU_MISC_SC			0x20f8
+#define CLK_CON_GAT_GATE_CLKCMU_NOCL0_NOC		0x20fc
+#define CLK_CON_GAT_GATE_CLKCMU_NOCL1A_NOC		0x2100
+#define CLK_CON_GAT_GATE_CLKCMU_NOCL1B_NOC		0x2104
+#define CLK_CON_GAT_GATE_CLKCMU_NOCL2AA_NOC		0x2108
+#define CLK_CON_GAT_GATE_CLKCMU_NOCL2AB_NOC		0x210c
+#define CLK_CON_GAT_GATE_CLKCMU_PERIC0_IP		0x2110
+#define CLK_CON_GAT_GATE_CLKCMU_PERIC0_NOC		0x2114
+#define CLK_CON_GAT_GATE_CLKCMU_PERIC1_IP		0x2118
+#define CLK_CON_GAT_GATE_CLKCMU_PERIC1_NOC		0x211c
+#define CLK_CON_GAT_GATE_CLKCMU_RGBP_MCFP		0x2120
+#define CLK_CON_GAT_GATE_CLKCMU_RGBP_RGBP		0x2124
+#define CLK_CON_GAT_GATE_CLKCMU_TNR_ALIGN		0x2128
+#define CLK_CON_GAT_GATE_CLKCMU_TNR_MERGE		0x212c
+#define CLK_CON_GAT_GATE_CLKCMU_TOP_CMUREF		0x2130
+#define CLK_CON_GAT_GATE_CLKCMU_TPU_NOC			0x2134
+#define CLK_CON_GAT_GATE_CLKCMU_TPU_TPU			0x2138
+#define CLK_CON_GAT_GATE_CLKCMU_TPU_TPUCTL		0x213c
+#define DMYQCH_CON_DFTMUX_CMU_QCH_CIS_CLK0		0x3004
+#define DMYQCH_CON_DFTMUX_CMU_QCH_CIS_CLK1		0x3008
+#define DMYQCH_CON_DFTMUX_CMU_QCH_CIS_CLK2		0x300c
+#define DMYQCH_CON_DFTMUX_CMU_QCH_CIS_CLK3		0x3010
+#define DMYQCH_CON_DFTMUX_CMU_QCH_CIS_CLK4		0x3014
+#define DMYQCH_CON_DFTMUX_CMU_QCH_CIS_CLK5		0x3018
+#define DMYQCH_CON_DFTMUX_CMU_QCH_CIS_CLK6		0x301c
+#define DMYQCH_CON_DFTMUX_CMU_QCH_CIS_CLK7		0x3020
+
+static const unsigned long top_clk_regs[] __initconst = {
+	DMYQCH_CON_DFTMUX_CMU_QCH_CIS_CLK0,
+	DMYQCH_CON_DFTMUX_CMU_QCH_CIS_CLK1,
+	DMYQCH_CON_DFTMUX_CMU_QCH_CIS_CLK2,
+	DMYQCH_CON_DFTMUX_CMU_QCH_CIS_CLK3,
+	DMYQCH_CON_DFTMUX_CMU_QCH_CIS_CLK4,
+	DMYQCH_CON_DFTMUX_CMU_QCH_CIS_CLK5,
+	DMYQCH_CON_DFTMUX_CMU_QCH_CIS_CLK6,
+	DMYQCH_CON_DFTMUX_CMU_QCH_CIS_CLK7,
+	CLKOUT_CON_BLK_CMU_CMU_TOP_CLKOUT0,
+	CMU_CMU_TOP_CONTROLLER_OPTION,
+	CMU_HCHGEN_CLKMUX,
+};
+
+static const struct samsung_pll_clock top_pll_clks[] __initconst = {
+	PLL(pll_0518x, CLK_FOUT_LF_MIF_PLL, "fout_lf_mif_pll", TOP_OSCCLK,
+	    PLL_LOCKTIME_PLL_LF_MIF, PLL_CON3_PLL_LF_MIF, NULL),
+	PLL(pll_0517x, CLK_FOUT_SHARED0_PLL, "fout_shared0_pll", TOP_OSCCLK,
+	    PLL_LOCKTIME_PLL_SHARED0, PLL_CON3_PLL_SHARED0, NULL),
+	PLL(pll_0517x, CLK_FOUT_SHARED1_PLL, "fout_shared1_pll", TOP_OSCCLK,
+	    PLL_LOCKTIME_PLL_SHARED1, PLL_CON3_PLL_SHARED1, NULL),
+	PLL(pll_0518x, CLK_FOUT_SHARED2_PLL, "fout_shared2_pll", TOP_OSCCLK,
+	    PLL_LOCKTIME_PLL_SHARED2, PLL_CON3_PLL_SHARED2, NULL),
+	PLL(pll_0518x, CLK_FOUT_SHARED3_PLL, "fout_shared3_pll", TOP_OSCCLK,
+	    PLL_LOCKTIME_PLL_SHARED3, PLL_CON3_PLL_SHARED3, NULL),
+	PLL(pll_0518x, CLK_FOUT_SPARE_PLL, "fout_spare_pll", TOP_OSCCLK,
+	    PLL_LOCKTIME_PLL_SPARE, PLL_CON3_PLL_SPARE, NULL),
+};
+
+PNAME(mout_pll_shared0_p)		= { TOP_OSCCLK, "fout_shared0_pll" };
+PNAME(mout_pll_shared1_p)		= { TOP_OSCCLK, "fout_shared1_pll" };
+PNAME(mout_pll_shared2_p)		= { TOP_OSCCLK, "fout_shared2_pll" };
+PNAME(mout_pll_shared3_p)		= { TOP_OSCCLK, "fout_shared3_pll" };
+PNAME(mout_pll_spare_p)			= { TOP_OSCCLK, "fout_spare_pll" };
+PNAME(mout_cmu_aur_aur_p)		= { "dout_cmu_shared0_div2",
+					    "dout_cmu_shared1_div2",
+					    "mout_pll_shared2",
+					    "mout_pll_shared3",
+					    "dout_cmu_shared0_div3",
+					    "dout_cmu_shared1_div3",
+					    "dout_cmu_shared0_div4",
+					    "mout_pll_spare" };
+PNAME(mout_cmu_aur_aurctl_p)		= { "mout_pll_shared2",
+					    "dout_cmu_shared0_div3",
+					    "mout_pll_shared3",
+					    "dout_cmu_shared1_div3",
+					    "dout_cmu_shared0_div4",
+					    "dout_cmu_shared1_div4",
+					    "dout_cmu_shared2_div2",
+					    "mout_pll_spare" };
+PNAME(mout_cmu_aur_noc_p)		= { "dout_cmu_shared0_div2",
+					    "dout_cmu_shared1_div2",
+					    "mout_pll_shared2",
+					    "mout_pll_shared3",
+					    "dout_cmu_shared0_div3",
+					    "dout_cmu_shared1_div3",
+					    "dout_cmu_shared0_div5",
+					    "mout_pll_spare" };
+PNAME(mout_cmu_bw_noc_p)		= { "dout_cmu_shared0_div3",
+					    "mout_pll_shared3",
+					    "dout_cmu_shared1_div3",
+					    "dout_cmu_shared0_div4",
+					    "dout_cmu_shared1_div4",
+					    "dout_cmu_shared2_div2",
+					    "mout_pll_spare",
+					    TOP_OSCCLK };
+PNAME(mout_cmu_cis_clk0_p)		= { TOP_OSCCLK,
+					    "dout_cmu_shared0_div3",
+					    "dout_cmu_shared1_div3",
+					    "dout_cmu_shared2_div2",
+					    "dout_cmu_shared3_div2",
+					    "mout_pll_spare",
+					    TOP_OSCCLK,
+					    TOP_OSCCLK };
+PNAME(mout_cmu_cis_clk1_p)		= { TOP_OSCCLK,
+					    "dout_cmu_shared0_div3",
+					    "dout_cmu_shared1_div3",
+					    "dout_cmu_shared2_div2",
+					    "dout_cmu_shared3_div2",
+					    "mout_pll_spare",
+					    TOP_OSCCLK,
+					    TOP_OSCCLK };
+PNAME(mout_cmu_cis_clk2_p)		= { TOP_OSCCLK,
+					    "dout_cmu_shared0_div3",
+					    "dout_cmu_shared1_div3",
+					    "dout_cmu_shared2_div2",
+					    "dout_cmu_shared3_div2",
+					    "mout_pll_spare",
+					    TOP_OSCCLK,
+					    TOP_OSCCLK };
+PNAME(mout_cmu_cis_clk3_p)		= { TOP_OSCCLK,
+					    "dout_cmu_shared0_div3",
+					    "dout_cmu_shared1_div3",
+					    "dout_cmu_shared2_div2",
+					    "dout_cmu_shared3_div2",
+					    "mout_pll_spare",
+					    TOP_OSCCLK,
+					    TOP_OSCCLK };
+PNAME(mout_cmu_cis_clk4_p)		= { TOP_OSCCLK,
+					    "dout_cmu_shared0_div3",
+					    "dout_cmu_shared1_div3",
+					    "dout_cmu_shared2_div2",
+					    "dout_cmu_shared3_div2",
+					    "mout_pll_spare",
+					    TOP_OSCCLK,
+					    TOP_OSCCLK };
+PNAME(mout_cmu_cis_clk5_p)		= { TOP_OSCCLK,
+					    "dout_cmu_shared0_div3",
+					    "dout_cmu_shared1_div3",
+					    "dout_cmu_shared2_div2",
+					    "dout_cmu_shared3_div2",
+					    "mout_pll_spare",
+					    TOP_OSCCLK,
+					    TOP_OSCCLK };
+PNAME(mout_cmu_cis_clk6_p)		= { TOP_OSCCLK,
+					    "dout_cmu_shared0_div3",
+					    "dout_cmu_shared1_div3",
+					    "dout_cmu_shared2_div2",
+					    "dout_cmu_shared3_div2",
+					    "mout_pll_spare",
+					    TOP_OSCCLK,
+					    TOP_OSCCLK };
+PNAME(mout_cmu_cis_clk7_p)		= { TOP_OSCCLK,
+					    "dout_cmu_shared0_div3",
+					    "dout_cmu_shared1_div3",
+					    "dout_cmu_shared2_div2",
+					    "dout_cmu_shared3_div2",
+					    "mout_pll_spare",
+					    TOP_OSCCLK,
+					    TOP_OSCCLK };
+PNAME(mout_cmu_cmu_boost_p)		= { "dout_cmu_shared0_div4",
+					    "dout_cmu_shared1_div4",
+					    "dout_cmu_shared2_div2",
+					    "dout_cmu_shared3_div2" };
+PNAME(mout_cmu_cmu_boost_option1_p)	= { "dout_cmu_cmu_boost",
+					    "gout_cmu_boost_option1" };
+PNAME(mout_cmu_cpucl0_bci_switch_p)	= { "mout_pll_shared1",
+					    "dout_cmu_shared0_div2",
+					    "dout_cmu_shared1_div2",
+					    "mout_pll_shared2",
+					    "mout_pll_shared3",
+					    "dout_cmu_shared0_div3",
+					    "dout_cmu_shared1_div3",
+					    "mout_pll_spare" };
+PNAME(mout_cmu_cpucl0_cpu_switch_p)	= { "mout_pll_shared1",
+					    "dout_cmu_shared0_div2",
+					    "dout_cmu_shared1_div2",
+					    "mout_pll_shared2",
+					    "mout_pll_shared3",
+					    "dout_cmu_shared0_div3",
+					    "dout_cmu_shared1_div3",
+					    "mout_pll_spare" };
+PNAME(mout_cmu_cpucl0_dbg_p)		= { "mout_pll_shared2",
+					    "mout_pll_shared3",
+					    "dout_cmu_shared0_div4",
+					    "dout_cmu_shared1_div4",
+					    "dout_cmu_shared2_div2",
+					    "mout_pll_spare",
+					    TOP_OSCCLK,
+					    TOP_OSCCLK };
+PNAME(mout_cmu_cpucl0_dsu_switch_p)	= { "mout_pll_shared1",
+					    "dout_cmu_shared0_div2",
+					    "dout_cmu_shared1_div2",
+					    "mout_pll_shared2",
+					    "mout_pll_shared3",
+					    "dout_cmu_shared0_div3",
+					    "dout_cmu_shared1_div3",
+					    "mout_pll_spare" };
+PNAME(mout_cmu_cpucl1_switch_p)		= { "mout_pll_shared1",
+					    "dout_cmu_shared0_div2",
+					    "dout_cmu_shared1_div2",
+					    "mout_pll_shared2",
+					    "mout_pll_shared3",
+					    "dout_cmu_shared0_div3",
+					    "dout_cmu_shared1_div3",
+					    "mout_pll_spare" };
+PNAME(mout_cmu_cpucl2_switch_p)		= { "mout_pll_shared1",
+					    "dout_cmu_shared0_div2",
+					    "dout_cmu_shared1_div2",
+					    "mout_pll_shared2",
+					    "mout_pll_shared3",
+					    "dout_cmu_shared0_div3",
+					    "dout_cmu_shared1_div3",
+					    "mout_pll_spare" };
+PNAME(mout_cmu_dpub_dsim_p)		= { "dout_cmu_shared0_div4",
+					    "dout_cmu_shared2_div2" };
+PNAME(mout_cmu_dpub_noc_p)		= { "dout_cmu_shared0_div3",
+					    "mout_pll_shared3",
+					    "dout_cmu_shared1_div3",
+					    "dout_cmu_shared0_div4",
+					    "dout_cmu_shared1_div4",
+					    "dout_cmu_shared2_div2",
+					    "mout_pll_spare",
+					    TOP_OSCCLK };
+PNAME(mout_cmu_dpuf0_noc_p)		= { "dout_cmu_shared0_div3",
+					    "mout_pll_shared3",
+					    "dout_cmu_shared1_div3",
+					    "dout_cmu_shared0_div4",
+					    "dout_cmu_shared1_div4",
+					    "dout_cmu_shared2_div2",
+					    "mout_pll_spare",
+					    TOP_OSCCLK };
+PNAME(mout_cmu_dpuf1_noc_p)		= { "dout_cmu_shared0_div3",
+					    "mout_pll_shared3",
+					    "dout_cmu_shared1_div3",
+					    "dout_cmu_shared0_div4",
+					    "dout_cmu_shared1_div4",
+					    "dout_cmu_shared2_div2",
+					    "mout_pll_spare",
+					    TOP_OSCCLK };
+PNAME(mout_cmu_eh_noc_p)		= { "dout_cmu_shared0_div2",
+					    "dout_cmu_shared1_div2",
+					    "mout_pll_shared2",
+					    "mout_pll_shared3",
+					    "dout_cmu_shared0_div3",
+					    "dout_cmu_shared1_div3",
+					    "dout_cmu_shared0_div5",
+					    "mout_pll_spare" };
+PNAME(mout_cmu_g2d_g2d_p)		= { "dout_cmu_shared0_div3",
+					    "mout_pll_shared3",
+					    "dout_cmu_shared1_div3",
+					    "dout_cmu_shared0_div4",
+					    "dout_cmu_shared1_div4",
+					    "dout_cmu_shared2_div2",
+					    "mout_pll_spare",
+					    TOP_OSCCLK };
+PNAME(mout_cmu_g2d_jpeg_p)		= { "dout_cmu_shared0_div4",
+					    "dout_cmu_shared1_div4",
+					    "dout_cmu_shared2_div2",
+					    "dout_cmu_shared3_div2",
+					    "mout_pll_spare",
+					    TOP_OSCCLK,
+					    TOP_OSCCLK,
+					    TOP_OSCCLK };
+PNAME(mout_cmu_g3d_glb_p)		= { "dout_cmu_shared0_div2",
+					    "dout_cmu_shared1_div2",
+					    "mout_pll_shared2",
+					    "mout_pll_shared3",
+					    "dout_cmu_shared0_div3",
+					    "dout_cmu_shared1_div3",
+					    "dout_cmu_shared0_div4",
+					    "mout_pll_spare" };
+PNAME(mout_cmu_g3d_nocd_p)		= { "dout_cmu_shared0_div2",
+					    "dout_cmu_shared1_div2",
+					    "mout_pll_shared2",
+					    "mout_pll_shared3",
+					    "dout_cmu_shared0_div3",
+					    "dout_cmu_shared1_div3",
+					    "dout_cmu_shared0_div4",
+					    "mout_pll_spare" };
+PNAME(mout_cmu_g3d_switch_p)		= { "mout_pll_shared2",
+					    "dout_cmu_shared0_div3",
+					    "mout_pll_shared3",
+					    "dout_cmu_shared1_div3",
+					    "dout_cmu_shared0_div4",
+					    "dout_cmu_shared1_div4",
+					    "mout_pll_spare",
+					    "mout_pll_spare" };
+PNAME(mout_cmu_g3d_trace_p)		= { "dout_cmu_shared0_div4",
+					    "dout_cmu_shared1_div4",
+					    "dout_cmu_shared2_div2",
+					    "dout_cmu_shared3_div2" };
+PNAME(mout_cmu_gdc_gdc0_p)		= { "dout_cmu_shared0_div3",
+					    "mout_pll_shared3",
+					    "dout_cmu_shared1_div3",
+					    "dout_cmu_shared0_div4",
+					    "dout_cmu_shared1_div4",
+					    "dout_cmu_shared2_div2",
+					    "mout_pll_spare",
+					    TOP_OSCCLK };
+PNAME(mout_cmu_gdc_gdc1_p)		= { "dout_cmu_shared0_div3",
+					    "mout_pll_shared3",
+					    "dout_cmu_shared1_div3",
+					    "dout_cmu_shared0_div4",
+					    "dout_cmu_shared1_div4",
+					    "dout_cmu_shared2_div2",
+					    "mout_pll_spare",
+					    TOP_OSCCLK };
+PNAME(mout_cmu_gdc_lme_p)		= { "dout_cmu_shared0_div3",
+					    "mout_pll_shared3",
+					    "dout_cmu_shared1_div3",
+					    "dout_cmu_shared0_div4",
+					    "dout_cmu_shared1_div4",
+					    "dout_cmu_shared2_div2",
+					    "mout_pll_spare",
+					    TOP_OSCCLK };
+PNAME(mout_cmu_gse_noc_p)		= { "dout_cmu_shared0_div3",
+					    "mout_pll_shared3",
+					    "dout_cmu_shared1_div3",
+					    "dout_cmu_shared0_div4",
+					    "dout_cmu_shared1_div4",
+					    "dout_cmu_shared2_div2",
+					    "mout_pll_spare",
+					    TOP_OSCCLK };
+PNAME(mout_cmu_hsi0_dpgtc_p)		= { TOP_OSCCLK,
+					    "dout_cmu_shared0_div4",
+					    "dout_cmu_shared2_div2",
+					    "mout_pll_spare" };
+PNAME(mout_cmu_hsi0_dposc_p)		= { TOP_OSCCLK, "dout_cmu_shared2_div2" };
+PNAME(mout_cmu_hsi0_noc_p)		= { "dout_cmu_shared0_div4",
+					    "dout_cmu_shared1_div4",
+					    "dout_cmu_shared2_div2",
+					    "dout_cmu_shared3_div2",
+					    "mout_pll_spare",
+					    TOP_OSCCLK,
+					    TOP_OSCCLK,
+					    TOP_OSCCLK };
+PNAME(mout_cmu_hsi0_peri_p)		= { "dout_cmu_shared0_div4",
+					    "dout_cmu_shared2_div2",
+					    "dout_cmu_shared3_div2",
+					    "mout_pll_spare" };
+PNAME(mout_cmu_hsi0_usb32drd_p)		= { TOP_OSCCLK, "dout_cmu_shared2_div2" };
+PNAME(mout_cmu_hsi0_usbdpdbg_p)		= { TOP_OSCCLK, "dout_cmu_shared2_div2" };
+PNAME(mout_cmu_hsi1_noc_p)		= { "dout_cmu_shared0_div4",
+					    "dout_cmu_shared1_div4",
+					    "dout_cmu_shared2_div2",
+					    "dout_cmu_shared3_div2",
+					    "mout_pll_spare",
+					    TOP_OSCCLK,
+					    TOP_OSCCLK,
+					    TOP_OSCCLK };
+PNAME(mout_cmu_hsi1_pcie_p)		= { TOP_OSCCLK, "dout_cmu_shared2_div2" };
+PNAME(mout_cmu_hsi2_mmc_card_p)		= { "mout_pll_shared2",
+					    "mout_pll_shared3",
+					    "dout_cmu_shared0_div4",
+					    "mout_pll_spare" };
+PNAME(mout_cmu_hsi2_noc_p)		= { "dout_cmu_shared0_div4",
+					    "dout_cmu_shared1_div4",
+					    "dout_cmu_shared2_div2",
+					    "dout_cmu_shared3_div2",
+					    "mout_pll_spare",
+					    TOP_OSCCLK,
+					    TOP_OSCCLK,
+					    TOP_OSCCLK };
+PNAME(mout_cmu_hsi2_pcie_p)		= { TOP_OSCCLK, "dout_cmu_shared2_div2" };
+PNAME(mout_cmu_hsi2_ufs_embd_p)		= { TOP_OSCCLK,
+					    "dout_cmu_shared0_div4",
+					    "dout_cmu_shared2_div2",
+					    "mout_pll_spare" };
+PNAME(mout_cmu_ispfe_noc_p)		= { "dout_cmu_shared0_div3",
+					    "mout_pll_shared3",
+					    "dout_cmu_shared1_div3",
+					    "dout_cmu_shared0_div4",
+					    "dout_cmu_shared1_div4",
+					    "dout_cmu_shared2_div2",
+					    "mout_pll_spare",
+					    TOP_OSCCLK };
+PNAME(mout_cmu_mcsc_noc_p)		= { "dout_cmu_shared0_div3",
+					    "mout_pll_shared3",
+					    "dout_cmu_shared1_div3",
+					    "dout_cmu_shared0_div4",
+					    "dout_cmu_shared1_div4",
+					    "dout_cmu_shared2_div2",
+					    "mout_pll_spare",
+					    TOP_OSCCLK };
+PNAME(mout_cmu_mfc_mfc_p)		= { "dout_cmu_shared0_div3",
+					    "mout_pll_shared3",
+					    "dout_cmu_shared1_div3",
+					    "dout_cmu_shared0_div4",
+					    "dout_cmu_shared1_div4",
+					    "dout_cmu_shared2_div2",
+					    "mout_pll_spare",
+					    TOP_OSCCLK };
+PNAME(mout_cmu_mif_nocp_p)		= { "dout_cmu_shared0_div4",
+					    "dout_cmu_shared1_div4",
+					    "dout_cmu_shared0_div5",
+					    "mout_pll_spare" };
+PNAME(mout_cmu_mif_switch_p)		= { "mout_pll_shared0",
+					    "mout_pll_shared1",
+					    "dout_cmu_shared0_div2",
+					    "dout_cmu_shared1_div2",
+					    "mout_pll_shared2",
+					    "dout_cmu_shared0_div3",
+					    "fout_lf_mif_pll",
+					    "mout_pll_spare" };
+PNAME(mout_cmu_misc_noc_p)		= { "dout_cmu_shared0_div4",
+					    "dout_cmu_shared2_div2",
+					    "dout_cmu_shared3_div2",
+					    "mout_pll_spare" };
+PNAME(mout_cmu_misc_sc_p)		= { "dout_cmu_shared0_div4",
+					    "dout_cmu_shared2_div2",
+					    "dout_cmu_shared3_div2",
+					    "mout_pll_spare" };
+PNAME(mout_cmu_nocl0_noc_p)		= { "dout_cmu_shared0_div2",
+					    "dout_cmu_shared1_div2",
+					    "mout_pll_shared2",
+					    "dout_cmu_shared0_div3",
+					    "mout_pll_shared3",
+					    "dout_cmu_shared1_div3",
+					    "dout_cmu_shared0_div5",
+					    "mout_pll_spare" };
+PNAME(mout_cmu_nocl1a_noc_p)		= { "dout_cmu_shared0_div2",
+					    "dout_cmu_shared1_div2",
+					    "mout_pll_shared2",
+					    "mout_pll_shared3",
+					    "dout_cmu_shared0_div3",
+					    "dout_cmu_shared1_div3",
+					    "dout_cmu_shared0_div5",
+					    "mout_pll_spare" };
+PNAME(mout_cmu_nocl1b_noc_p)		= { "mout_pll_shared2",
+					    "mout_pll_shared3",
+					    "dout_cmu_shared1_div3",
+					    "dout_cmu_shared0_div4",
+					    "dout_cmu_shared1_div4",
+					    "dout_cmu_shared2_div2",
+					    "mout_pll_spare",
+					    TOP_OSCCLK };
+PNAME(mout_cmu_nocl2aa_noc_p)		= { "mout_pll_shared2",
+					    "mout_pll_shared3",
+					    "dout_cmu_shared1_div3",
+					    "dout_cmu_shared0_div4",
+					    "dout_cmu_shared1_div4",
+					    "dout_cmu_shared2_div2",
+					    "mout_pll_spare",
+					    TOP_OSCCLK };
+PNAME(mout_cmu_nocl2ab_noc_p)		= { "mout_pll_shared2",
+					    "mout_pll_shared3",
+					    "dout_cmu_shared1_div3",
+					    "dout_cmu_shared0_div4",
+					    "dout_cmu_shared1_div4",
+					    "dout_cmu_shared2_div2",
+					    "mout_pll_spare",
+					    TOP_OSCCLK };
+PNAME(mout_cmu_peric0_ip_p)		= { "dout_cmu_shared0_div4",
+					    "dout_cmu_shared2_div2",
+					    "dout_cmu_shared3_div2",
+					    "mout_pll_spare" };
+PNAME(mout_cmu_peric0_noc_p)		= { "dout_cmu_shared0_div4",
+					    "dout_cmu_shared2_div2",
+					    "dout_cmu_shared3_div2",
+					    "mout_pll_spare" };
+PNAME(mout_cmu_peric1_ip_p)		= { "dout_cmu_shared0_div4",
+					    "dout_cmu_shared2_div2",
+					    "dout_cmu_shared3_div2",
+					    "mout_pll_spare" };
+PNAME(mout_cmu_peric1_noc_p)		= { "dout_cmu_shared0_div4",
+					    "dout_cmu_shared2_div2",
+					    "dout_cmu_shared3_div2",
+					    "mout_pll_spare" };
+PNAME(mout_cmu_rgbp_mcfp_p)		= { "dout_cmu_shared0_div3",
+					    "mout_pll_shared3",
+					    "dout_cmu_shared1_div3",
+					    "dout_cmu_shared0_div4",
+					    "dout_cmu_shared1_div4",
+					    "dout_cmu_shared2_div2",
+					    "mout_pll_spare",
+					    TOP_OSCCLK };
+PNAME(mout_cmu_rgbp_rgbp_p)		= { "dout_cmu_shared0_div3",
+					    "mout_pll_shared3",
+					    "dout_cmu_shared1_div3",
+					    "dout_cmu_shared0_div4",
+					    "dout_cmu_shared1_div4",
+					    "dout_cmu_shared2_div2",
+					    "mout_pll_spare",
+					    TOP_OSCCLK };
+PNAME(mout_cmu_tnr_align_p)		= { "dout_cmu_shared0_div3",
+					    "mout_pll_shared3",
+					    "dout_cmu_shared1_div3",
+					    "dout_cmu_shared0_div4",
+					    "dout_cmu_shared1_div4",
+					    "dout_cmu_shared2_div2",
+					    "mout_pll_spare",
+					    TOP_OSCCLK };
+PNAME(mout_cmu_tnr_merge_p)		= { "dout_cmu_shared0_div3",
+					    "mout_pll_shared3",
+					    "dout_cmu_shared1_div3",
+					    "dout_cmu_shared0_div4",
+					    "dout_cmu_shared1_div4",
+					    "dout_cmu_shared2_div2",
+					    "mout_pll_spare",
+					    TOP_OSCCLK };
+PNAME(mout_cmu_top_boost_option1_p)	= { TOP_OSCCLK,
+					    "gout_cmu_boost_option1" };
+PNAME(mout_cmu_top_cmuref_p)		= { "dout_cmu_shared0_div4",
+					    "dout_cmu_shared1_div4",
+					    "dout_cmu_shared2_div2",
+					    "dout_cmu_shared3_div2" };
+PNAME(mout_cmu_tpu_noc_p)		= { "dout_cmu_shared0_div2",
+					    "dout_cmu_shared1_div2",
+					    "mout_pll_shared2",
+					    "mout_pll_shared3",
+					    "dout_cmu_shared0_div3",
+					    "dout_cmu_shared1_div3",
+					    "dout_cmu_shared0_div4",
+					    "mout_pll_spare" };
+PNAME(mout_cmu_tpu_tpu_p)		= { "dout_cmu_shared0_div2",
+					    "dout_cmu_shared1_div2",
+					    "mout_pll_shared2",
+					    "mout_pll_shared3",
+					    "dout_cmu_shared0_div3",
+					    "dout_cmu_shared1_div3",
+					    "dout_cmu_shared0_div4",
+					    "mout_pll_spare" };
+PNAME(mout_cmu_tpu_tpuctl_p)		= { "dout_cmu_shared0_div2",
+					    "dout_cmu_shared1_div2",
+					    "mout_pll_shared2",
+					    "mout_pll_shared3",
+					    "dout_cmu_shared0_div3",
+					    "dout_cmu_shared1_div3",
+					    "dout_cmu_shared0_div4",
+					    "mout_pll_spare" };
+PNAME(mout_cmu_yuvp_noc_p)		= { "dout_cmu_shared0_div3",
+					    "mout_pll_shared3",
+					    "dout_cmu_shared1_div3",
+					    "dout_cmu_shared0_div4",
+					    "dout_cmu_shared1_div4",
+					    "dout_cmu_shared2_div2",
+					    "mout_pll_spare",
+					    TOP_OSCCLK };
+PNAME(mout_cmu_cmuref_p)		= { "mout_cmu_top_boost_option1",
+					    "dout_cmu_cmuref" };
+
+static const struct samsung_mux_clock top_mux_clks[] __initconst = {
+	MUX(CLK_MOUT_PLL_SHARED0, "mout_pll_shared0", mout_pll_shared0_p,
+	    PLL_CON0_PLL_SHARED0, 4, 1),
+	MUX(CLK_MOUT_PLL_SHARED1, "mout_pll_shared1", mout_pll_shared1_p,
+	    PLL_CON0_PLL_SHARED1, 4, 1),
+	MUX(CLK_MOUT_PLL_SHARED2, "mout_pll_shared2", mout_pll_shared2_p,
+	    PLL_CON0_PLL_SHARED2, 4, 1),
+	MUX(CLK_MOUT_PLL_SHARED3, "mout_pll_shared3", mout_pll_shared3_p,
+	    PLL_CON0_PLL_SHARED3, 4, 1),
+	MUX(CLK_MOUT_PLL_SPARE, "mout_pll_spare", mout_pll_spare_p,
+	    PLL_CON0_PLL_SPARE, 4, 1),
+	MUX(CLK_MOUT_CMU_AUR_AUR, "mout_cmu_aur_aur", mout_cmu_aur_aur_p,
+	    CLK_CON_MUX_MUX_CLKCMU_AUR_AUR, 0, 3),
+	MUX(CLK_MOUT_CMU_AUR_AURCTL, "mout_cmu_aur_aurctl",
+	    mout_cmu_aur_aurctl_p,
+	    CLK_CON_MUX_MUX_CLKCMU_AUR_AURCTL, 0, 3),
+	MUX(CLK_MOUT_CMU_AUR_NOC, "mout_cmu_aur_noc", mout_cmu_aur_noc_p,
+	    CLK_CON_MUX_MUX_CLKCMU_AUR_NOC, 0, 3),
+	MUX(CLK_MOUT_CMU_BW_NOC, "mout_cmu_bw_noc", mout_cmu_bw_noc_p,
+	    CLK_CON_MUX_MUX_CLKCMU_BW_NOC, 0, 3),
+	MUX(CLK_MOUT_CMU_CIS_CLK0, "mout_cmu_cis_clk0", mout_cmu_cis_clk0_p,
+	    CLK_CON_MUX_MUX_CLKCMU_CIS_CLK0, 0, 3),
+	MUX(CLK_MOUT_CMU_CIS_CLK1, "mout_cmu_cis_clk1", mout_cmu_cis_clk1_p,
+	    CLK_CON_MUX_MUX_CLKCMU_CIS_CLK1, 0, 3),
+	MUX(CLK_MOUT_CMU_CIS_CLK2, "mout_cmu_cis_clk2", mout_cmu_cis_clk2_p,
+	    CLK_CON_MUX_MUX_CLKCMU_CIS_CLK2, 0, 3),
+	MUX(CLK_MOUT_CMU_CIS_CLK3, "mout_cmu_cis_clk3", mout_cmu_cis_clk3_p,
+	    CLK_CON_MUX_MUX_CLKCMU_CIS_CLK3, 0, 3),
+	MUX(CLK_MOUT_CMU_CIS_CLK4, "mout_cmu_cis_clk4", mout_cmu_cis_clk4_p,
+	    CLK_CON_MUX_MUX_CLKCMU_CIS_CLK4, 0, 3),
+	MUX(CLK_MOUT_CMU_CIS_CLK5, "mout_cmu_cis_clk5", mout_cmu_cis_clk5_p,
+	    CLK_CON_MUX_MUX_CLKCMU_CIS_CLK5, 0, 3),
+	MUX(CLK_MOUT_CMU_CIS_CLK6, "mout_cmu_cis_clk6", mout_cmu_cis_clk6_p,
+	    CLK_CON_MUX_MUX_CLKCMU_CIS_CLK6, 0, 3),
+	MUX(CLK_MOUT_CMU_CIS_CLK7, "mout_cmu_cis_clk7", mout_cmu_cis_clk7_p,
+	    CLK_CON_MUX_MUX_CLKCMU_CIS_CLK7, 0, 3),
+	MUX(CLK_MOUT_CMU_CMU_BOOST, "mout_cmu_cmu_boost", mout_cmu_cmu_boost_p,
+	    CLK_CON_MUX_MUX_CLKCMU_CMU_BOOST, 0, 2),
+	MUX(CLK_MOUT_CMU_CMU_BOOST_OPTION1, "mout_cmu_cmu_boost_option1",
+	    mout_cmu_cmu_boost_option1_p,
+	    CLK_CON_MUX_MUX_CLKCMU_CMU_BOOST_OPTION1, 0, 1),
+	MUX(CLK_MOUT_CMU_CPUCL0_BCI_SWITCH, "mout_cmu_cpucl0_bci_switch",
+	    mout_cmu_cpucl0_bci_switch_p,
+	    CLK_CON_MUX_MUX_CLKCMU_CPUCL0_BCI_SWITCH, 0, 3),
+	MUX(CLK_MOUT_CMU_CPUCL0_CPU_SWITCH, "mout_cmu_cpucl0_cpu_switch",
+	    mout_cmu_cpucl0_cpu_switch_p,
+	    CLK_CON_MUX_MUX_CLKCMU_CPUCL0_CPU_SWITCH, 0, 3),
+	MUX(CLK_MOUT_CMU_CPUCL0_DBG, "mout_cmu_cpucl0_dbg",
+	    mout_cmu_cpucl0_dbg_p,
+	    CLK_CON_MUX_MUX_CLKCMU_CPUCL0_DBG, 0, 3),
+	MUX(CLK_MOUT_CMU_CPUCL0_DSU_SWITCH, "mout_cmu_cpucl0_dsu_switch",
+	    mout_cmu_cpucl0_dsu_switch_p,
+	    CLK_CON_MUX_MUX_CLKCMU_CPUCL0_DSU_SWITCH, 0, 3),
+	MUX(CLK_MOUT_CMU_CPUCL1_SWITCH, "mout_cmu_cpucl1_switch",
+	    mout_cmu_cpucl1_switch_p,
+	    CLK_CON_MUX_MUX_CLKCMU_CPUCL1_SWITCH, 0, 3),
+	MUX(CLK_MOUT_CMU_CPUCL2_SWITCH, "mout_cmu_cpucl2_switch",
+	    mout_cmu_cpucl2_switch_p,
+	    CLK_CON_MUX_MUX_CLKCMU_CPUCL2_SWITCH, 0, 3),
+	MUX(CLK_MOUT_CMU_DPUB_DSIM, "mout_cmu_dpub_dsim", mout_cmu_dpub_dsim_p,
+	    CLK_CON_MUX_MUX_CLKCMU_DPUB_DSIM, 0, 1),
+	MUX(CLK_MOUT_CMU_DPUB_NOC, "mout_cmu_dpub_noc", mout_cmu_dpub_noc_p,
+	    CLK_CON_MUX_MUX_CLKCMU_DPUB_NOC, 0, 3),
+	MUX(CLK_MOUT_CMU_DPUF0_NOC, "mout_cmu_dpuf0_noc", mout_cmu_dpuf0_noc_p,
+	    CLK_CON_MUX_MUX_CLKCMU_DPUF0_NOC, 0, 3),
+	MUX(CLK_MOUT_CMU_DPUF1_NOC, "mout_cmu_dpuf1_noc", mout_cmu_dpuf1_noc_p,
+	    CLK_CON_MUX_MUX_CLKCMU_DPUF1_NOC, 0, 3),
+	MUX(CLK_MOUT_CMU_EH_NOC, "mout_cmu_eh_noc", mout_cmu_eh_noc_p,
+	    CLK_CON_MUX_MUX_CLKCMU_EH_NOC, 0, 3),
+	MUX(CLK_MOUT_CMU_G2D_G2D, "mout_cmu_g2d_g2d", mout_cmu_g2d_g2d_p,
+	    CLK_CON_MUX_MUX_CLKCMU_G2D_G2D, 0, 3),
+	MUX(CLK_MOUT_CMU_G2D_JPEG, "mout_cmu_g2d_jpeg", mout_cmu_g2d_jpeg_p,
+	    CLK_CON_MUX_MUX_CLKCMU_G2D_JPEG, 0, 3),
+	MUX(CLK_MOUT_CMU_G3D_GLB, "mout_cmu_g3d_glb", mout_cmu_g3d_glb_p,
+	    CLK_CON_MUX_MUX_CLKCMU_G3D_GLB, 0, 3),
+	MUX(CLK_MOUT_CMU_G3D_NOCD, "mout_cmu_g3d_nocd", mout_cmu_g3d_nocd_p,
+	    CLK_CON_MUX_MUX_CLKCMU_G3D_NOCD, 0, 3),
+	MUX(CLK_MOUT_CMU_G3D_SWITCH, "mout_cmu_g3d_switch",
+	    mout_cmu_g3d_switch_p,
+	    CLK_CON_MUX_MUX_CLKCMU_G3D_SWITCH, 0, 3),
+	MUX(CLK_MOUT_CMU_G3D_TRACE, "mout_cmu_g3d_trace", mout_cmu_g3d_trace_p,
+	    CLK_CON_MUX_MUX_CLKCMU_G3D_TRACE, 0, 2),
+	MUX(CLK_MOUT_CMU_GDC_GDC0, "mout_cmu_gdc_gdc0", mout_cmu_gdc_gdc0_p,
+	    CLK_CON_MUX_MUX_CLKCMU_GDC_GDC0, 0, 3),
+	MUX(CLK_MOUT_CMU_GDC_GDC1, "mout_cmu_gdc_gdc1", mout_cmu_gdc_gdc1_p,
+	    CLK_CON_MUX_MUX_CLKCMU_GDC_GDC1, 0, 3),
+	MUX(CLK_MOUT_CMU_GDC_LME, "mout_cmu_gdc_lme", mout_cmu_gdc_lme_p,
+	    CLK_CON_MUX_MUX_CLKCMU_GDC_LME, 0, 3),
+	MUX(CLK_MOUT_CMU_GSE_NOC, "mout_cmu_gse_noc", mout_cmu_gse_noc_p,
+	    CLK_CON_MUX_MUX_CLKCMU_GSE_NOC, 0, 3),
+	MUX(CLK_MOUT_CMU_HSI0_DPGTC, "mout_cmu_hsi0_dpgtc",
+	    mout_cmu_hsi0_dpgtc_p,
+	    CLK_CON_MUX_MUX_CLKCMU_HSI0_DPGTC, 0, 2),
+	MUX(CLK_MOUT_CMU_HSI0_DPOSC, "mout_cmu_hsi0_dposc",
+	    mout_cmu_hsi0_dposc_p,
+	    CLK_CON_MUX_MUX_CLKCMU_HSI0_DPOSC, 0, 1),
+	MUX(CLK_MOUT_CMU_HSI0_NOC, "mout_cmu_hsi0_noc", mout_cmu_hsi0_noc_p,
+	    CLK_CON_MUX_MUX_CLKCMU_HSI0_NOC, 0, 3),
+	MUX(CLK_MOUT_CMU_HSI0_PERI, "mout_cmu_hsi0_peri", mout_cmu_hsi0_peri_p,
+	    CLK_CON_MUX_MUX_CLKCMU_HSI0_PERI, 0, 2),
+	MUX(CLK_MOUT_CMU_HSI0_USB32DRD, "mout_cmu_hsi0_usb32drd",
+	    mout_cmu_hsi0_usb32drd_p,
+	    CLK_CON_MUX_MUX_CLKCMU_HSI0_USB32DRD, 0, 1),
+	MUX(CLK_MOUT_CMU_HSI0_USBDPDBG, "mout_cmu_hsi0_usbdpdbg",
+	    mout_cmu_hsi0_usbdpdbg_p,
+	    CLK_CON_MUX_MUX_CLKCMU_HSI0_USBDPDBG, 0, 1),
+	MUX(CLK_MOUT_CMU_HSI1_NOC, "mout_cmu_hsi1_noc", mout_cmu_hsi1_noc_p,
+	    CLK_CON_MUX_MUX_CLKCMU_HSI1_NOC, 0, 3),
+	MUX(CLK_MOUT_CMU_HSI1_PCIE, "mout_cmu_hsi1_pcie", mout_cmu_hsi1_pcie_p,
+	    CLK_CON_MUX_MUX_CLKCMU_HSI1_PCIE, 0, 1),
+	MUX(CLK_MOUT_CMU_HSI2_MMC_CARD, "mout_cmu_hsi2_mmc_card",
+	    mout_cmu_hsi2_mmc_card_p,
+	    CLK_CON_MUX_MUX_CLKCMU_HSI2_MMC_CARD, 0, 2),
+	MUX(CLK_MOUT_CMU_HSI2_NOC, "mout_cmu_hsi2_noc", mout_cmu_hsi2_noc_p,
+	    CLK_CON_MUX_MUX_CLKCMU_HSI2_NOC, 0, 3),
+	MUX(CLK_MOUT_CMU_HSI2_PCIE, "mout_cmu_hsi2_pcie", mout_cmu_hsi2_pcie_p,
+	    CLK_CON_MUX_MUX_CLKCMU_HSI2_PCIE, 0, 1),
+	MUX(CLK_MOUT_CMU_HSI2_UFS_EMBD, "mout_cmu_hsi2_ufs_embd",
+	    mout_cmu_hsi2_ufs_embd_p,
+	    CLK_CON_MUX_MUX_CLKCMU_HSI2_UFS_EMBD, 0, 2),
+	MUX(CLK_MOUT_CMU_ISPFE_NOC, "mout_cmu_ispfe_noc", mout_cmu_ispfe_noc_p,
+	    CLK_CON_MUX_MUX_CLKCMU_ISPFE_NOC, 0, 3),
+	MUX(CLK_MOUT_CMU_MCSC_NOC, "mout_cmu_mcsc_noc", mout_cmu_mcsc_noc_p,
+	    CLK_CON_MUX_MUX_CLKCMU_MCSC_NOC, 0, 3),
+	MUX(CLK_MOUT_CMU_MFC_MFC, "mout_cmu_mfc_mfc", mout_cmu_mfc_mfc_p,
+	    CLK_CON_MUX_MUX_CLKCMU_MFC_MFC, 0, 3),
+	MUX(CLK_MOUT_CMU_MIF_NOCP, "mout_cmu_mif_nocp", mout_cmu_mif_nocp_p,
+	    CLK_CON_MUX_MUX_CLKCMU_MIF_NOCP, 0, 2),
+	MUX(CLK_MOUT_CMU_MIF_SWITCH, "mout_cmu_mif_switch",
+	    mout_cmu_mif_switch_p,
+	    CLK_CON_MUX_MUX_CLKCMU_MIF_SWITCH, 0, 3),
+	MUX(CLK_MOUT_CMU_MISC_NOC, "mout_cmu_misc_noc", mout_cmu_misc_noc_p,
+	    CLK_CON_MUX_MUX_CLKCMU_MISC_NOC, 0, 2),
+	MUX(CLK_MOUT_CMU_MISC_SC, "mout_cmu_misc_sc", mout_cmu_misc_sc_p,
+	    CLK_CON_MUX_MUX_CLKCMU_MISC_SC, 0, 2),
+	MUX(CLK_MOUT_CMU_NOCL0_NOC, "mout_cmu_nocl0_noc", mout_cmu_nocl0_noc_p,
+	    CLK_CON_MUX_MUX_CLKCMU_NOCL0_NOC, 0, 3),
+	MUX(CLK_MOUT_CMU_NOCL1A_NOC, "mout_cmu_nocl1a_noc",
+	    mout_cmu_nocl1a_noc_p,
+	    CLK_CON_MUX_MUX_CLKCMU_NOCL1A_NOC, 0, 3),
+	MUX(CLK_MOUT_CMU_NOCL1B_NOC, "mout_cmu_nocl1b_noc",
+	    mout_cmu_nocl1b_noc_p,
+	    CLK_CON_MUX_MUX_CLKCMU_NOCL1B_NOC, 0, 3),
+	MUX(CLK_MOUT_CMU_NOCL2AA_NOC, "mout_cmu_nocl2aa_noc",
+	    mout_cmu_nocl2aa_noc_p,
+	    CLK_CON_MUX_MUX_CLKCMU_NOCL2AA_NOC, 0, 3),
+	MUX(CLK_MOUT_CMU_NOCL2AB_NOC, "mout_cmu_nocl2ab_noc",
+	    mout_cmu_nocl2ab_noc_p,
+	    CLK_CON_MUX_MUX_CLKCMU_NOCL2AB_NOC, 0, 3),
+	MUX(CLK_MOUT_CMU_PERIC0_IP, "mout_cmu_peric0_ip", mout_cmu_peric0_ip_p,
+	    CLK_CON_MUX_MUX_CLKCMU_PERIC0_IP, 0, 2),
+	MUX(CLK_MOUT_CMU_PERIC0_NOC, "mout_cmu_peric0_noc",
+	    mout_cmu_peric0_noc_p,
+	    CLK_CON_MUX_MUX_CLKCMU_PERIC0_NOC, 0, 2),
+	MUX(CLK_MOUT_CMU_PERIC1_IP, "mout_cmu_peric1_ip", mout_cmu_peric1_ip_p,
+	    CLK_CON_MUX_MUX_CLKCMU_PERIC1_IP, 0, 2),
+	MUX(CLK_MOUT_CMU_PERIC1_NOC, "mout_cmu_peric1_noc",
+	    mout_cmu_peric1_noc_p,
+	    CLK_CON_MUX_MUX_CLKCMU_PERIC1_NOC, 0, 2),
+	MUX(CLK_MOUT_CMU_RGBP_MCFP, "mout_cmu_rgbp_mcfp", mout_cmu_rgbp_mcfp_p,
+	    CLK_CON_MUX_MUX_CLKCMU_RGBP_MCFP, 0, 3),
+	MUX(CLK_MOUT_CMU_RGBP_RGBP, "mout_cmu_rgbp_rgbp", mout_cmu_rgbp_rgbp_p,
+	    CLK_CON_MUX_MUX_CLKCMU_RGBP_RGBP, 0, 3),
+	MUX(CLK_MOUT_CMU_TNR_ALIGN, "mout_cmu_tnr_align", mout_cmu_tnr_align_p,
+	    CLK_CON_MUX_MUX_CLKCMU_TNR_ALIGN, 0, 3),
+	MUX(CLK_MOUT_CMU_TNR_MERGE, "mout_cmu_tnr_merge", mout_cmu_tnr_merge_p,
+	    CLK_CON_MUX_MUX_CLKCMU_TNR_MERGE, 0, 3),
+	MUX(CLK_MOUT_CMU_TOP_BOOST_OPTION1, "mout_cmu_top_boost_option1",
+	    mout_cmu_top_boost_option1_p,
+	    CLK_CON_MUX_MUX_CLKCMU_TOP_BOOST_OPTION1, 0, 1),
+	MUX(CLK_MOUT_CMU_TOP_CMUREF, "mout_cmu_top_cmuref",
+	    mout_cmu_top_cmuref_p,
+	    CLK_CON_MUX_MUX_CLKCMU_TOP_CMUREF, 0, 2),
+	MUX(CLK_MOUT_CMU_TPU_NOC, "mout_cmu_tpu_noc", mout_cmu_tpu_noc_p,
+	    CLK_CON_MUX_MUX_CLKCMU_TPU_NOC, 0, 3),
+	MUX(CLK_MOUT_CMU_TPU_TPU, "mout_cmu_tpu_tpu", mout_cmu_tpu_tpu_p,
+	    CLK_CON_MUX_MUX_CLKCMU_TPU_TPU, 0, 3),
+	MUX(CLK_MOUT_CMU_TPU_TPUCTL, "mout_cmu_tpu_tpuctl",
+	    mout_cmu_tpu_tpuctl_p,
+	    CLK_CON_MUX_MUX_CLKCMU_TPU_TPUCTL, 0, 3),
+	MUX(CLK_MOUT_CMU_YUVP_NOC, "mout_cmu_yuvp_noc", mout_cmu_yuvp_noc_p,
+	    CLK_CON_MUX_MUX_CLKCMU_YUVP_NOC, 0, 3),
+	MUX(CLK_MOUT_CMU_CMUREF, "mout_cmu_cmuref", mout_cmu_cmuref_p,
+	    CLK_CON_MUX_MUX_CMU_CMUREF, 0, 1),
+};
+
+static const struct samsung_div_clock top_div_clks[] __initconst = {
+	DIV(CLK_DOUT_CMU_AUR_AUR, "dout_cmu_aur_aur", "gout_cmu_aur_aur",
+	    CLK_CON_DIV_CLKCMU_AUR_AUR, 0, 4),
+	DIV(CLK_DOUT_CMU_AUR_AURCTL, "dout_cmu_aur_aurctl",
+	    "gout_cmu_aur_aurctl",
+	    CLK_CON_DIV_CLKCMU_AUR_AURCTL, 0, 4),
+	DIV(CLK_DOUT_CMU_AUR_NOC, "dout_cmu_aur_noc", "gout_cmu_aur_noc",
+	    CLK_CON_DIV_CLKCMU_AUR_NOC, 0, 4),
+	DIV(CLK_DOUT_CMU_BW_NOC, "dout_cmu_bw_noc", "gout_cmu_bw_noc",
+	    CLK_CON_DIV_CLKCMU_BW_NOC, 0, 4),
+	DIV(CLK_DOUT_CMU_CIS_CLK0, "dout_cmu_cis_clk0", "gout_cmu_cis_clk0",
+	    CLK_CON_DIV_CLKCMU_CIS_CLK0, 0, 5),
+	DIV(CLK_DOUT_CMU_CIS_CLK1, "dout_cmu_cis_clk1", "gout_cmu_cis_clk1",
+	    CLK_CON_DIV_CLKCMU_CIS_CLK1, 0, 5),
+	DIV(CLK_DOUT_CMU_CIS_CLK2, "dout_cmu_cis_clk2", "gout_cmu_cis_clk2",
+	    CLK_CON_DIV_CLKCMU_CIS_CLK2, 0, 5),
+	DIV(CLK_DOUT_CMU_CIS_CLK3, "dout_cmu_cis_clk3", "gout_cmu_cis_clk3",
+	    CLK_CON_DIV_CLKCMU_CIS_CLK3, 0, 5),
+	DIV(CLK_DOUT_CMU_CIS_CLK4, "dout_cmu_cis_clk4", "gout_cmu_cis_clk4",
+	    CLK_CON_DIV_CLKCMU_CIS_CLK4, 0, 5),
+	DIV(CLK_DOUT_CMU_CIS_CLK5, "dout_cmu_cis_clk5", "gout_cmu_cis_clk5",
+	    CLK_CON_DIV_CLKCMU_CIS_CLK5, 0, 5),
+	DIV(CLK_DOUT_CMU_CIS_CLK6, "dout_cmu_cis_clk6", "gout_cmu_cis_clk6",
+	    CLK_CON_DIV_CLKCMU_CIS_CLK6, 0, 5),
+	DIV(CLK_DOUT_CMU_CIS_CLK7, "dout_cmu_cis_clk7", "gout_cmu_cis_clk7",
+	    CLK_CON_DIV_CLKCMU_CIS_CLK7, 0, 5),
+	DIV(CLK_DOUT_CMU_CPUCL0_BCI_SWITCH, "dout_cmu_cpucl0_bci_switch",
+	    "gout_cmu_cpucl0_bci_switch",
+	    CLK_CON_DIV_CLKCMU_CPUCL0_BCI_SWITCH, 0, 3),
+	DIV(CLK_DOUT_CMU_CPUCL0_CPU_SWITCH, "dout_cmu_cpucl0_cpu_switch",
+	    "gout_cmu_cpucl0_cpu_switch",
+	    CLK_CON_DIV_CLKCMU_CPUCL0_CPU_SWITCH, 0, 3),
+	DIV(CLK_DOUT_CMU_CPUCL0_DBG, "dout_cmu_cpucl0_dbg",
+	    "gout_cmu_cpucl0_dbg_noc",
+	    CLK_CON_DIV_CLKCMU_CPUCL0_DBG, 0, 4),
+	DIV(CLK_DOUT_CMU_CPUCL0_DSU_SWITCH, "dout_cmu_cpucl0_dsu_switch",
+	    "gout_cmu_cpucl0_dsu_switch",
+	    CLK_CON_DIV_CLKCMU_CPUCL0_DSU_SWITCH, 0, 3),
+	DIV(CLK_DOUT_CMU_CPUCL1_SWITCH, "dout_cmu_cpucl1_switch",
+	    "gout_cmu_cpucl1_switch",
+	    CLK_CON_DIV_CLKCMU_CPUCL1_SWITCH, 0, 3),
+	DIV(CLK_DOUT_CMU_CPUCL2_SWITCH, "dout_cmu_cpucl2_switch",
+	    "gout_cmu_cpucl2_switch",
+	    CLK_CON_DIV_CLKCMU_CPUCL2_SWITCH, 0, 3),
+	DIV(CLK_DOUT_CMU_DPUB_DSIM, "dout_cmu_dpub_dsim", "gout_cmu_dpub_dsim",
+	    CLK_CON_DIV_CLKCMU_DPUB_DSIM, 0, 4),
+	DIV(CLK_DOUT_CMU_DPUB_NOC, "dout_cmu_dpub_noc", "gout_cmu_dpub_noc",
+	    CLK_CON_DIV_CLKCMU_DPUB_NOC, 0, 4),
+	DIV(CLK_DOUT_CMU_DPUF0_NOC, "dout_cmu_dpuf0_noc", "gout_cmu_dpuf0_noc",
+	    CLK_CON_DIV_CLKCMU_DPUF0_NOC, 0, 4),
+	DIV(CLK_DOUT_CMU_DPUF1_NOC, "dout_cmu_dpuf1_noc", "gout_cmu_dpuf1_noc",
+	    CLK_CON_DIV_CLKCMU_DPUF1_NOC, 0, 4),
+	DIV(CLK_DOUT_CMU_EH_NOC, "dout_cmu_eh_noc", "gout_cmu_eh_noc",
+	    CLK_CON_DIV_CLKCMU_EH_NOC, 0, 4),
+	DIV(CLK_DOUT_CMU_G2D_G2D, "dout_cmu_g2d_g2d", "gout_cmu_g2d_g2d",
+	    CLK_CON_DIV_CLKCMU_G2D_G2D, 0, 4),
+	DIV(CLK_DOUT_CMU_G2D_JPEG, "dout_cmu_g2d_jpeg", "gout_cmu_g2d_jpeg",
+	    CLK_CON_DIV_CLKCMU_G2D_JPEG, 0, 4),
+	DIV(CLK_DOUT_CMU_G3D_GLB, "dout_cmu_g3d_glb", "gout_cmu_g3d_glb",
+	    CLK_CON_DIV_CLKCMU_G3D_GLB, 0, 4),
+	DIV(CLK_DOUT_CMU_G3D_NOCD, "dout_cmu_g3d_nocd", "gout_cmu_g3d_nocd",
+	    CLK_CON_DIV_CLKCMU_G3D_NOCD, 0, 4),
+	DIV(CLK_DOUT_CMU_G3D_SWITCH, "dout_cmu_g3d_switch",
+	    "gout_cmu_g3d_switch",
+	    CLK_CON_DIV_CLKCMU_G3D_SWITCH, 0, 3),
+	DIV(CLK_DOUT_CMU_G3D_TRACE, "dout_cmu_g3d_trace", "gout_cmu_g3d_trace",
+	    CLK_CON_DIV_CLKCMU_G3D_TRACE, 0, 4),
+	DIV(CLK_DOUT_CMU_GDC_GDC0, "dout_cmu_gdc_gdc0", "gout_cmu_gdc_gdc0",
+	    CLK_CON_DIV_CLKCMU_GDC_GDC0, 0, 4),
+	DIV(CLK_DOUT_CMU_GDC_GDC1, "dout_cmu_gdc_gdc1", "gout_cmu_gdc_gdc1",
+	    CLK_CON_DIV_CLKCMU_GDC_GDC1, 0, 4),
+	DIV(CLK_DOUT_CMU_GDC_LME, "dout_cmu_gdc_lme", "gout_cmu_gdc_lme",
+	    CLK_CON_DIV_CLKCMU_GDC_LME, 0, 4),
+	DIV(CLK_DOUT_CMU_GSE_NOC, "dout_cmu_gse_noc", "gout_cmu_gse_noc",
+	    CLK_CON_DIV_CLKCMU_GSE_NOC, 0, 4),
+	DIV(CLK_DOUT_CMU_HSI0_DPGTC, "dout_cmu_hsi0_dpgtc",
+	    "gout_cmu_hsi0_dpgtc",
+	    CLK_CON_DIV_CLKCMU_HSI0_DPGTC, 0, 4),
+	DIV(CLK_DOUT_CMU_HSI0_DPOSC, "dout_cmu_hsi0_dposc",
+	    "gout_cmu_hsi0_dposc",
+	    CLK_CON_DIV_CLKCMU_HSI0_DPOSC, 0, 5),
+	DIV(CLK_DOUT_CMU_HSI0_NOC, "dout_cmu_hsi0_noc", "gout_cmu_hsi0_noc",
+	    CLK_CON_DIV_CLKCMU_HSI0_NOC, 0, 4),
+	DIV(CLK_DOUT_CMU_HSI0_PERI, "dout_cmu_hsi0_peri", "gout_cmu_hsi0_peri",
+	    CLK_CON_DIV_CLKCMU_HSI0_PERI, 0, 4),
+	DIV(CLK_DOUT_CMU_HSI0_USB32DRD, "dout_cmu_hsi0_usb32drd",
+	    "gout_cmu_hsi0_usb32drd",
+	    CLK_CON_DIV_CLKCMU_HSI0_USB32DRD, 0, 5),
+	DIV(CLK_DOUT_CMU_HSI1_NOC, "dout_cmu_hsi1_noc", "gout_cmu_hsi1_noc",
+	    CLK_CON_DIV_CLKCMU_HSI1_NOC, 0, 4),
+	DIV(CLK_DOUT_CMU_HSI1_PCIE, "dout_cmu_hsi1_pcie", "gout_cmu_hsi1_pcie",
+	    CLK_CON_DIV_CLKCMU_HSI1_PCIE, 0, 3),
+	DIV(CLK_DOUT_CMU_HSI2_MMC_CARD, "dout_cmu_hsi2_mmc_card",
+	    "gout_cmu_hsi2_mmccard",
+	    CLK_CON_DIV_CLKCMU_HSI2_MMC_CARD, 0, 9),
+	DIV(CLK_DOUT_CMU_HSI2_NOC, "dout_cmu_hsi2_noc", "gout_cmu_hsi2_noc",
+	    CLK_CON_DIV_CLKCMU_HSI2_NOC, 0, 4),
+	DIV(CLK_DOUT_CMU_HSI2_PCIE, "dout_cmu_hsi2_pcie", "gout_cmu_hsi2_pcie",
+	    CLK_CON_DIV_CLKCMU_HSI2_PCIE, 0, 3),
+	DIV(CLK_DOUT_CMU_HSI2_UFS_EMBD, "dout_cmu_hsi2_ufs_embd",
+	    "gout_cmu_hsi2_ufs_embd",
+	    CLK_CON_DIV_CLKCMU_HSI2_UFS_EMBD, 0, 4),
+	DIV(CLK_DOUT_CMU_ISPFE_NOC, "dout_cmu_ispfe_noc", "gout_cmu_ispfe_noc",
+	    CLK_CON_DIV_CLKCMU_ISPFE_NOC, 0, 4),
+	DIV(CLK_DOUT_CMU_MCSC_NOC, "dout_cmu_mcsc_noc", "gout_cmu_mcsc_noc",
+	    CLK_CON_DIV_CLKCMU_MCSC_NOC, 0, 4),
+	DIV(CLK_DOUT_CMU_MFC_MFC, "dout_cmu_mfc_mfc", "gout_cmu_mfc_mfc",
+	    CLK_CON_DIV_CLKCMU_MFC_MFC, 0, 4),
+	DIV(CLK_DOUT_CMU_MIF_NOCP, "dout_cmu_mif_nocp", "gout_cmu_mif_nocp",
+	    CLK_CON_DIV_CLKCMU_MIF_NOCP, 0, 4),
+	DIV(CLK_DOUT_CMU_MISC_NOC, "dout_cmu_misc_noc", "gout_cmu_misc_noc",
+	    CLK_CON_DIV_CLKCMU_MISC_NOC, 0, 4),
+	DIV(CLK_DOUT_CMU_MISC_SC, "dout_cmu_misc_sc", "gout_cmu_misc_sc",
+	    CLK_CON_DIV_CLKCMU_MISC_SC, 0, 4),
+	DIV(CLK_DOUT_CMU_NOCL0_NOC, "dout_cmu_nocl0_noc", "gout_cmu_nocl0_noc",
+	    CLK_CON_DIV_CLKCMU_NOCL0_NOC, 0, 4),
+	DIV(CLK_DOUT_CMU_NOCL1A_NOC, "dout_cmu_nocl1a_noc",
+	    "gout_cmu_nocl1a_noc",
+	    CLK_CON_DIV_CLKCMU_NOCL1A_NOC, 0, 4),
+	DIV(CLK_DOUT_CMU_NOCL1B_NOC, "dout_cmu_nocl1b_noc",
+	    "gout_cmu_nocl1b_noc",
+	    CLK_CON_DIV_CLKCMU_NOCL1B_NOC, 0, 4),
+	DIV(CLK_DOUT_CMU_NOCL2AA_NOC, "dout_cmu_nocl2aa_noc",
+	    "gout_cmu_nocl2aa_noc",
+	    CLK_CON_DIV_CLKCMU_NOCL2AA_NOC, 0, 4),
+	DIV(CLK_DOUT_CMU_NOCL2AB_NOC, "dout_cmu_nocl2ab_noc",
+	    "gout_cmu_nocl2ab_noc",
+	    CLK_CON_DIV_CLKCMU_NOCL2AB_NOC, 0, 4),
+	DIV(CLK_DOUT_CMU_PERIC0_IP, "dout_cmu_peric0_ip", "gout_cmu_peric0_ip",
+	    CLK_CON_DIV_CLKCMU_PERIC0_IP, 0, 4),
+	DIV(CLK_DOUT_CMU_PERIC0_NOC, "dout_cmu_peric0_noc",
+	    "gout_cmu_peric0_noc",
+	    CLK_CON_DIV_CLKCMU_PERIC0_NOC, 0, 4),
+	DIV(CLK_DOUT_CMU_PERIC1_IP, "dout_cmu_peric1_ip", "gout_cmu_peric1_ip",
+	    CLK_CON_DIV_CLKCMU_PERIC1_IP, 0, 4),
+	DIV(CLK_DOUT_CMU_PERIC1_NOC, "dout_cmu_peric1_noc",
+	    "gout_cmu_peric1_noc",
+	    CLK_CON_DIV_CLKCMU_PERIC1_NOC, 0, 4),
+	DIV(CLK_DOUT_CMU_RGBP_MCFP, "dout_cmu_rgbp_mcfp", "gout_cmu_rgbp_mcfp",
+	    CLK_CON_DIV_CLKCMU_RGBP_MCFP, 0, 4),
+	DIV(CLK_DOUT_CMU_RGBP_RGBP, "dout_cmu_rgbp_rgbp", "gout_cmu_rgbp_rgbp",
+	    CLK_CON_DIV_CLKCMU_RGBP_RGBP, 0, 4),
+	DIV(CLK_DOUT_CMU_TNR_ALIGN, "dout_cmu_tnr_align", "gout_cmu_tnr_align",
+	    CLK_CON_DIV_CLKCMU_TNR_ALIGN, 0, 4),
+	DIV(CLK_DOUT_CMU_TNR_MERGE, "dout_cmu_tnr_merge", "gout_cmu_tnr_merge",
+	    CLK_CON_DIV_CLKCMU_TNR_MERGE, 0, 4),
+	DIV(CLK_DOUT_CMU_TPU_NOC, "dout_cmu_tpu_noc", "gout_cmu_tpu_noc",
+	    CLK_CON_DIV_CLKCMU_TPU_NOC, 0, 4),
+	DIV(CLK_DOUT_CMU_TPU_TPU, "dout_cmu_tpu_tpu", "gout_cmu_tpu_tpu",
+	    CLK_CON_DIV_CLKCMU_TPU_TPU, 0, 4),
+	DIV(CLK_DOUT_CMU_TPU_TPUCTL, "dout_cmu_tpu_tpuctl",
+	    "gout_cmu_tpu_tpuctl",
+	    CLK_CON_DIV_CLKCMU_TPU_TPUCTL, 0, 4),
+	DIV(CLK_DOUT_CMU_YUVP_NOC, "dout_cmu_yuvp_noc", "gout_cmu_dns_noc",
+	    CLK_CON_DIV_CLKCMU_YUVP_NOC, 0, 4),
+	DIV(CLK_DOUT_CMU_CMU_BOOST, "dout_cmu_cmu_boost",
+	    "gout_cmu_cmu_boost",
+	    CLK_CON_DIV_DIV_CLKCMU_CMU_BOOST, 0, 2),
+	DIV(CLK_DOUT_CMU_CMUREF, "dout_cmu_cmuref", "gout_cmu_top_cmuref",
+	    CLK_CON_DIV_DIV_CLK_CMU_CMUREF, 0, 2),
+	DIV(CLK_DOUT_CMU_SHARED0_DIV5, "dout_cmu_shared0_div5",
+	    "mout_pll_shared0",
+	    CLK_CON_DIV_PLL_SHARED0_DIV5, 0, 3),
+};
+
+static const struct samsung_fixed_factor_clock top_ffactor_clks[] __initconst = {
+	FFACTOR(CLK_DOUT_CMU_SHARED0_DIV2, "dout_cmu_shared0_div2",
+		"mout_pll_shared0", 1, 2, 0),
+	FFACTOR(CLK_DOUT_CMU_SHARED0_DIV3, "dout_cmu_shared0_div3",
+		"mout_pll_shared0", 1, 3, 0),
+	FFACTOR(CLK_DOUT_CMU_SHARED0_DIV4, "dout_cmu_shared0_div4",
+		"dout_cmu_shared0_div2", 1, 2, 0),
+	FFACTOR(CLK_DOUT_CMU_SHARED1_DIV2, "dout_cmu_shared1_div2",
+		"mout_pll_shared1", 1, 2, 0),
+	FFACTOR(CLK_DOUT_CMU_SHARED1_DIV3, "dout_cmu_shared1_div3",
+		"mout_pll_shared1", 1, 3, 0),
+	FFACTOR(CLK_DOUT_CMU_SHARED1_DIV4, "dout_cmu_shared1_div4",
+		"mout_pll_shared1", 1, 4, 0),
+	FFACTOR(CLK_DOUT_CMU_SHARED2_DIV2, "dout_cmu_shared2_div2",
+		"mout_pll_shared2", 1, 2, 0),
+	FFACTOR(CLK_DOUT_CMU_SHARED3_DIV2, "dout_cmu_shared3_div2",
+		"mout_pll_shared3", 1, 2, 0),
+	FFACTOR(CLK_DOUT_CMU_HSI0_USBDPDBG, "dout_cmu_hsi0_usbdpdbg",
+		"gout_cmu_hsi0_usbdpdbg", 1, 4, 0),
+	FFACTOR(CLK_DOUT_CMU_OTP, "dout_cmu_otp", TOP_OSCCLK, 1, 8, 0),
+};
+
+static const struct samsung_gate_clock top_gate_clks[] __initconst = {
+	GATE(CLK_GOUT_CMU_CPUCL0_BOOST, "gout_cmu_cpucl0_boost",
+	     "mout_cmu_cmu_boost_option1",
+	     CLK_CON_GAT_CLKCMU_CPUCL0_BOOST, 21, 0, 0),
+	GATE(CLK_GOUT_CMU_CPUCL1_BOOST, "gout_cmu_cpucl1_boost",
+	     "mout_cmu_cmu_boost_option1",
+	     CLK_CON_GAT_CLKCMU_CPUCL1_BOOST, 21, 0, 0),
+	GATE(CLK_GOUT_CMU_CPUCL2_BOOST, "gout_cmu_cpucl2_boost",
+	     "mout_cmu_cmu_boost_option1",
+	     CLK_CON_GAT_CLKCMU_CPUCL2_BOOST, 21, 0, 0),
+	GATE(CLK_GOUT_CMU_MIF_BOOST, "gout_cmu_mif_boost",
+	     "mout_cmu_cmu_boost_option1",
+	     CLK_CON_GAT_CLKCMU_MIF_BOOST, 21, 0, 0),
+	GATE(CLK_GOUT_CMU_MIF_SWITCH, "gout_cmu_mif_switch",
+	     "mout_cmu_mif_switch",
+	     CLK_CON_GAT_CLKCMU_MIF_SWITCH, 21, 0, 0),
+	GATE(CLK_GOUT_CMU_NOCL0_BOOST, "gout_cmu_nocl0_boost",
+	     "mout_cmu_cmu_boost_option1",
+	     CLK_CON_GAT_CLKCMU_NOCL0_BOOST, 21, 0, 0),
+	GATE(CLK_GOUT_CMU_NOCL1A_BOOST, "gout_cmu_nocl1a_boost",
+	     "mout_cmu_cmu_boost_option1",
+	     CLK_CON_GAT_CLKCMU_NOCL1A_BOOST, 21, 0, 0),
+	GATE(CLK_GOUT_CMU_NOCL1B_BOOST, "gout_cmu_nocl1b_boost",
+	     "mout_cmu_cmu_boost_option1",
+	     CLK_CON_GAT_CLKCMU_NOCL1B_BOOST, 21, 0, 0),
+	GATE(CLK_GOUT_CMU_NOCL2AA_BOOST, "gout_cmu_nocl2aa_boost",
+	     "mout_cmu_cmu_boost_option1",
+	     CLK_CON_GAT_CLKCMU_NOCL2AA_BOOST, 21, 0, 0),
+	GATE(CLK_GOUT_CMU_NOCL2AB_BOOST, "gout_cmu_nocl2ab_boost",
+	     "mout_cmu_cmu_boost_option1",
+	     CLK_CON_GAT_CLKCMU_NOCL2AB_BOOST, 21, 0, 0),
+	GATE(CLK_GOUT_CMU_AUR_AUR, "gout_cmu_aur_aur", "mout_cmu_aur_aur",
+	     CLK_CON_GAT_GATE_CLKCMU_AUR_AUR, 21, 0, 0),
+	GATE(CLK_GOUT_CMU_AUR_AURCTL, "gout_cmu_aur_aurctl",
+	     "mout_cmu_aur_aurctl",
+	     CLK_CON_GAT_GATE_CLKCMU_AUR_AURCTL, 21, 0, 0),
+	GATE(CLK_GOUT_CMU_AUR_NOC, "gout_cmu_aur_noc", "mout_cmu_aur_noc",
+	     CLK_CON_GAT_GATE_CLKCMU_AUR_NOC, 21, 0, 0),
+	GATE(CLK_GOUT_CMU_BW_NOC, "gout_cmu_bw_noc", "mout_cmu_bw_noc",
+	     CLK_CON_GAT_GATE_CLKCMU_BW_NOC, 21, 0, 0),
+	GATE(CLK_GOUT_CMU_CIS_CLK0, "gout_cmu_cis_clk0", "mout_cmu_cis_clk0",
+	     CLK_CON_GAT_GATE_CLKCMU_CIS_CLK0, 21, 0, 0),
+	GATE(CLK_GOUT_CMU_CIS_CLK1, "gout_cmu_cis_clk1", "mout_cmu_cis_clk1",
+	     CLK_CON_GAT_GATE_CLKCMU_CIS_CLK1, 21, 0, 0),
+	GATE(CLK_GOUT_CMU_CIS_CLK2, "gout_cmu_cis_clk2", "mout_cmu_cis_clk2",
+	     CLK_CON_GAT_GATE_CLKCMU_CIS_CLK2, 21, 0, 0),
+	GATE(CLK_GOUT_CMU_CIS_CLK3, "gout_cmu_cis_clk3", "mout_cmu_cis_clk3",
+	     CLK_CON_GAT_GATE_CLKCMU_CIS_CLK3, 21, 0, 0),
+	GATE(CLK_GOUT_CMU_CIS_CLK4, "gout_cmu_cis_clk4", "mout_cmu_cis_clk4",
+	     CLK_CON_GAT_GATE_CLKCMU_CIS_CLK4, 21, 0, 0),
+	GATE(CLK_GOUT_CMU_CIS_CLK5, "gout_cmu_cis_clk5", "mout_cmu_cis_clk5",
+	     CLK_CON_GAT_GATE_CLKCMU_CIS_CLK5, 21, 0, 0),
+	GATE(CLK_GOUT_CMU_CIS_CLK6, "gout_cmu_cis_clk6", "mout_cmu_cis_clk6",
+	     CLK_CON_GAT_GATE_CLKCMU_CIS_CLK6, 21, 0, 0),
+	GATE(CLK_GOUT_CMU_CIS_CLK7, "gout_cmu_cis_clk7", "mout_cmu_cis_clk7",
+	     CLK_CON_GAT_GATE_CLKCMU_CIS_CLK7, 21, 0, 0),
+	GATE(CLK_GOUT_CMU_CMU_BOOST, "gout_cmu_cmu_boost", "mout_cmu_cmu_boost",
+	     CLK_CON_GAT_GATE_CLKCMU_CMU_BOOST, 21, 0, 0),
+	GATE(CLK_GOUT_CMU_CPUCL0_BCI_SWITCH, "gout_cmu_cpucl0_bci_switch",
+	     "mout_cmu_cpucl0_bci_switch",
+	     CLK_CON_GAT_GATE_CLKCMU_CPUCL0_BCI_SWITCH, 21, 0, 0),
+	GATE(CLK_GOUT_CMU_CPUCL0_CPU_SWITCH, "gout_cmu_cpucl0_cpu_switch",
+	     "mout_cmu_cpucl0_cpu_switch",
+	     CLK_CON_GAT_GATE_CLKCMU_CPUCL0_CPU_SWITCH, 21, 0, 0),
+	GATE(CLK_GOUT_CMU_CPUCL0_DBG_NOC, "gout_cmu_cpucl0_dbg_noc",
+	     "mout_cmu_cpucl0_dbg",
+	     CLK_CON_GAT_GATE_CLKCMU_CPUCL0_DBG_NOC, 21, 0, 0),
+	GATE(CLK_GOUT_CMU_CPUCL0_DSU_SWITCH, "gout_cmu_cpucl0_dsu_switch",
+	     "mout_cmu_cpucl0_dsu_switch",
+	     CLK_CON_GAT_GATE_CLKCMU_CPUCL0_DSU_SWITCH, 21, 0, 0),
+	GATE(CLK_GOUT_CMU_CPUCL1_SWITCH, "gout_cmu_cpucl1_switch",
+	     "mout_cmu_cpucl1_switch",
+	     CLK_CON_GAT_GATE_CLKCMU_CPUCL1_SWITCH, 21, 0, 0),
+	GATE(CLK_GOUT_CMU_CPUCL2_SWITCH, "gout_cmu_cpucl2_switch",
+	     "mout_cmu_cpucl2_switch",
+	     CLK_CON_GAT_GATE_CLKCMU_CPUCL2_SWITCH, 21, 0, 0),
+	GATE(CLK_GOUT_CMU_DNS_NOC, "gout_cmu_dns_noc", "mout_cmu_yuvp_noc",
+	     CLK_CON_GAT_GATE_CLKCMU_DNS_NOC, 21, 0, 0),
+	GATE(CLK_GOUT_CMU_DPUB_DSIM, "gout_cmu_dpub_dsim", "mout_cmu_dpub_dsim",
+	     CLK_CON_GAT_GATE_CLKCMU_DPUB_DSIM, 21, 0, 0),
+	GATE(CLK_GOUT_CMU_DPUB_NOC, "gout_cmu_dpub_noc", "mout_cmu_dpub_noc",
+	     CLK_CON_GAT_GATE_CLKCMU_DPUB_NOC, 21, 0, 0),
+	GATE(CLK_GOUT_CMU_DPUF0_NOC, "gout_cmu_dpuf0_noc", "mout_cmu_dpuf0_noc",
+	     CLK_CON_GAT_GATE_CLKCMU_DPUF0_NOC, 21, 0, 0),
+	GATE(CLK_GOUT_CMU_DPUF1_NOC, "gout_cmu_dpuf1_noc", "mout_cmu_dpuf1_noc",
+	     CLK_CON_GAT_GATE_CLKCMU_DPUF1_NOC, 21, 0, 0),
+	GATE(CLK_GOUT_CMU_EH_NOC, "gout_cmu_eh_noc", "mout_cmu_eh_noc",
+	     CLK_CON_GAT_GATE_CLKCMU_EH_NOC, 21, 0, 0),
+	GATE(CLK_GOUT_CMU_G2D_G2D, "gout_cmu_g2d_g2d", "mout_cmu_g2d_g2d",
+	     CLK_CON_GAT_GATE_CLKCMU_G2D_G2D, 21, 0, 0),
+	GATE(CLK_GOUT_CMU_G2D_JPEG, "gout_cmu_g2d_jpeg", "mout_cmu_g2d_jpeg",
+	     CLK_CON_GAT_GATE_CLKCMU_G2D_JPEG, 21, 0, 0),
+	GATE(CLK_GOUT_CMU_G3D_GLB, "gout_cmu_g3d_glb", "mout_cmu_g3d_glb",
+	     CLK_CON_GAT_GATE_CLKCMU_G3D_GLB, 21, 0, 0),
+	GATE(CLK_GOUT_CMU_G3D_NOCD, "gout_cmu_g3d_nocd", "mout_cmu_g3d_nocd",
+	     CLK_CON_GAT_GATE_CLKCMU_G3D_NOCD, 21, 0, 0),
+	GATE(CLK_GOUT_CMU_G3D_SWITCH, "gout_cmu_g3d_switch",
+	     "mout_cmu_g3d_switch",
+	     CLK_CON_GAT_GATE_CLKCMU_G3D_SWITCH, 21, 0, 0),
+	GATE(CLK_GOUT_CMU_G3D_TRACE, "gout_cmu_g3d_trace", "mout_cmu_g3d_trace",
+	     CLK_CON_GAT_GATE_CLKCMU_G3D_TRACE, 21, 0, 0),
+	GATE(CLK_GOUT_CMU_GDC_GDC0, "gout_cmu_gdc_gdc0", "mout_cmu_gdc_gdc0",
+	     CLK_CON_GAT_GATE_CLKCMU_GDC_GDC0, 21, 0, 0),
+	GATE(CLK_GOUT_CMU_GDC_GDC1, "gout_cmu_gdc_gdc1", "mout_cmu_gdc_gdc1",
+	     CLK_CON_GAT_GATE_CLKCMU_GDC_GDC1, 21, 0, 0),
+	GATE(CLK_GOUT_CMU_GDC_LME, "gout_cmu_gdc_lme", "mout_cmu_gdc_lme",
+	     CLK_CON_GAT_GATE_CLKCMU_GDC_LME, 21, 0, 0),
+	GATE(CLK_GOUT_CMU_GSE_NOC, "gout_cmu_gse_noc", "mout_cmu_gse_noc",
+	     CLK_CON_GAT_GATE_CLKCMU_GSE_NOC, 21, 0, 0),
+	GATE(CLK_GOUT_CMU_HSI0_DPGTC, "gout_cmu_hsi0_dpgtc",
+	     "mout_cmu_hsi0_dpgtc",
+	     CLK_CON_GAT_GATE_CLKCMU_HSI0_DPGTC, 21, 0, 0),
+	GATE(CLK_GOUT_CMU_HSI0_DPOSC, "gout_cmu_hsi0_dposc",
+	     "mout_cmu_hsi0_dposc",
+	     CLK_CON_GAT_GATE_CLKCMU_HSI0_DPOSC, 21, 0, 0),
+	GATE(CLK_GOUT_CMU_HSI0_NOC, "gout_cmu_hsi0_noc", "mout_cmu_hsi0_noc",
+	     CLK_CON_GAT_GATE_CLKCMU_HSI0_NOC, 21, 0, 0),
+	GATE(CLK_GOUT_CMU_HSI0_PERI, "gout_cmu_hsi0_peri", "mout_cmu_hsi0_peri",
+	     CLK_CON_GAT_GATE_CLKCMU_HSI0_PERI, 21, 0, 0),
+	GATE(CLK_GOUT_CMU_HSI0_USB32DRD, "gout_cmu_hsi0_usb32drd",
+	     "mout_cmu_hsi0_usb32drd",
+	     CLK_CON_GAT_GATE_CLKCMU_HSI0_USB32DRD, 21, 0, 0),
+	GATE(CLK_GOUT_CMU_HSI0_USBDPDBG, "gout_cmu_hsi0_usbdpdbg",
+	     "mout_cmu_hsi0_usbdpdbg",
+	     CLK_CON_GAT_GATE_CLKCMU_HSI0_USBDPDBG, 21, 0, 0),
+	GATE(CLK_GOUT_CMU_HSI1_NOC, "gout_cmu_hsi1_noc", "mout_cmu_hsi1_noc",
+	     CLK_CON_GAT_GATE_CLKCMU_HSI1_NOC, 21, 0, 0),
+	GATE(CLK_GOUT_CMU_HSI1_PCIE, "gout_cmu_hsi1_pcie", "mout_cmu_hsi1_pcie",
+	     CLK_CON_GAT_GATE_CLKCMU_HSI1_PCIE, 21, 0, 0),
+	GATE(CLK_GOUT_CMU_HSI2_MMCCARD, "gout_cmu_hsi2_mmccard",
+	     "mout_cmu_hsi2_mmc_card",
+	     CLK_CON_GAT_GATE_CLKCMU_HSI2_MMCCARD, 21, 0, 0),
+	GATE(CLK_GOUT_CMU_HSI2_NOC, "gout_cmu_hsi2_noc", "mout_cmu_hsi2_noc",
+	     CLK_CON_GAT_GATE_CLKCMU_HSI2_NOC, 21, 0, 0),
+	GATE(CLK_GOUT_CMU_HSI2_PCIE, "gout_cmu_hsi2_pcie", "mout_cmu_hsi2_pcie",
+	     CLK_CON_GAT_GATE_CLKCMU_HSI2_PCIE, 21, 0, 0),
+	GATE(CLK_GOUT_CMU_HSI2_UFS_EMBD, "gout_cmu_hsi2_ufs_embd",
+	     "mout_cmu_hsi2_ufs_embd",
+	     CLK_CON_GAT_GATE_CLKCMU_HSI2_UFS_EMBD, 21, 0, 0),
+	GATE(CLK_GOUT_CMU_ISPFE_NOC, "gout_cmu_ispfe_noc", "mout_cmu_ispfe_noc",
+	     CLK_CON_GAT_GATE_CLKCMU_ISPFE_NOC, 21, 0, 0),
+	GATE(CLK_GOUT_CMU_MCSC_NOC, "gout_cmu_mcsc_noc", "mout_cmu_mcsc_noc",
+	     CLK_CON_GAT_GATE_CLKCMU_MCSC_NOC, 21, 0, 0),
+	GATE(CLK_GOUT_CMU_MFC_MFC, "gout_cmu_mfc_mfc", "mout_cmu_mfc_mfc",
+	     CLK_CON_GAT_GATE_CLKCMU_MFC_MFC, 21, 0, 0),
+	GATE(CLK_GOUT_CMU_MIF_NOCP, "gout_cmu_mif_nocp", "mout_cmu_mif_nocp",
+	     CLK_CON_GAT_GATE_CLKCMU_MIF_NOCP, 21, 0, 0),
+	GATE(CLK_GOUT_CMU_MISC_NOC, "gout_cmu_misc_noc", "mout_cmu_misc_noc",
+	     CLK_CON_GAT_GATE_CLKCMU_MISC_NOC, 21, 0, 0),
+	GATE(CLK_GOUT_CMU_MISC_SC, "gout_cmu_misc_sc", "mout_cmu_misc_sc",
+	     CLK_CON_GAT_GATE_CLKCMU_MISC_SC, 21, 0, 0),
+	GATE(CLK_GOUT_CMU_NOCL0_NOC, "gout_cmu_nocl0_noc", "mout_cmu_nocl0_noc",
+	     CLK_CON_GAT_GATE_CLKCMU_NOCL0_NOC, 21, 0, 0),
+	GATE(CLK_GOUT_CMU_NOCL1A_NOC, "gout_cmu_nocl1a_noc",
+	     "mout_cmu_nocl1a_noc",
+	     CLK_CON_GAT_GATE_CLKCMU_NOCL1A_NOC, 21, 0, 0),
+	GATE(CLK_GOUT_CMU_NOCL1B_NOC, "gout_cmu_nocl1b_noc",
+	     "mout_cmu_nocl1b_noc",
+	     CLK_CON_GAT_GATE_CLKCMU_NOCL1B_NOC, 21, 0, 0),
+	GATE(CLK_GOUT_CMU_NOCL2AA_NOC, "gout_cmu_nocl2aa_noc",
+	     "mout_cmu_nocl2aa_noc",
+	     CLK_CON_GAT_GATE_CLKCMU_NOCL2AA_NOC, 21, 0, 0),
+	GATE(CLK_GOUT_CMU_NOCL2AB_NOC, "gout_cmu_nocl2ab_noc",
+	     "mout_cmu_nocl2ab_noc",
+	     CLK_CON_GAT_GATE_CLKCMU_NOCL2AB_NOC, 21, 0, 0),
+	GATE(CLK_GOUT_CMU_PERIC0_IP, "gout_cmu_peric0_ip", "mout_cmu_peric0_ip",
+	     CLK_CON_GAT_GATE_CLKCMU_PERIC0_IP, 21, 0, 0),
+	GATE(CLK_GOUT_CMU_PERIC0_NOC, "gout_cmu_peric0_noc",
+	     "mout_cmu_peric0_noc",
+	     CLK_CON_GAT_GATE_CLKCMU_PERIC0_NOC, 21, 0, 0),
+	GATE(CLK_GOUT_CMU_PERIC1_IP, "gout_cmu_peric1_ip", "mout_cmu_peric1_ip",
+	     CLK_CON_GAT_GATE_CLKCMU_PERIC1_IP, 21, 0, 0),
+	GATE(CLK_GOUT_CMU_PERIC1_NOC, "gout_cmu_peric1_noc",
+	     "mout_cmu_peric1_noc",
+	     CLK_CON_GAT_GATE_CLKCMU_PERIC1_NOC, 21, 0, 0),
+	GATE(CLK_GOUT_CMU_RGBP_MCFP, "gout_cmu_rgbp_mcfp", "mout_cmu_rgbp_mcfp",
+	     CLK_CON_GAT_GATE_CLKCMU_RGBP_MCFP, 21, 0, 0),
+	GATE(CLK_GOUT_CMU_RGBP_RGBP, "gout_cmu_rgbp_rgbp", "mout_cmu_rgbp_rgbp",
+	     CLK_CON_GAT_GATE_CLKCMU_RGBP_RGBP, 21, 0, 0),
+	GATE(CLK_GOUT_CMU_TNR_ALIGN, "gout_cmu_tnr_align", "mout_cmu_tnr_align",
+	     CLK_CON_GAT_GATE_CLKCMU_TNR_ALIGN, 21, 0, 0),
+	GATE(CLK_GOUT_CMU_TNR_MERGE, "gout_cmu_tnr_merge", "mout_cmu_tnr_merge",
+	     CLK_CON_GAT_GATE_CLKCMU_TNR_MERGE, 21, 0, 0),
+	GATE(CLK_GOUT_CMU_TOP_CMUREF, "gout_cmu_top_cmuref",
+	     "mout_cmu_top_cmuref",
+	     CLK_CON_GAT_GATE_CLKCMU_TOP_CMUREF, 21, 0, 0),
+	GATE(CLK_GOUT_CMU_TPU_NOC, "gout_cmu_tpu_noc", "mout_cmu_tpu_noc",
+	     CLK_CON_GAT_GATE_CLKCMU_TPU_NOC, 21, 0, 0),
+	GATE(CLK_GOUT_CMU_TPU_TPU, "gout_cmu_tpu_tpu", "mout_cmu_tpu_tpu",
+	     CLK_CON_GAT_GATE_CLKCMU_TPU_TPU, 21, 0, 0),
+	GATE(CLK_GOUT_CMU_TPU_TPUCTL, "gout_cmu_tpu_tpuctl",
+	     "mout_cmu_tpu_tpuctl",
+	     CLK_CON_GAT_GATE_CLKCMU_TPU_TPUCTL, 21, 0, 0),
+};
+
+static const struct samsung_cmu_info top_cmu_info __initconst = {
+	.pll_clks		= top_pll_clks,
+	.nr_pll_clks		= ARRAY_SIZE(top_pll_clks),
+	.mux_clks		= top_mux_clks,
+	.nr_mux_clks		= ARRAY_SIZE(top_mux_clks),
+	.div_clks		= top_div_clks,
+	.nr_div_clks		= ARRAY_SIZE(top_div_clks),
+	.fixed_factor_clks	= top_ffactor_clks,
+	.nr_fixed_factor_clks	= ARRAY_SIZE(top_ffactor_clks),
+	.gate_clks		= top_gate_clks,
+	.nr_gate_clks		= ARRAY_SIZE(top_gate_clks),
+	.nr_clk_ids		= CLKS_NR_TOP,
+	.clk_regs		= top_clk_regs,
+	.nr_clk_regs		= ARRAY_SIZE(top_clk_regs),
+	.auto_clock_gate	= true,
+	.gate_dbg_offset	= GS301_GATE_DBG_OFFSET,
+	.option_offset		= CMU_CMU_TOP_CONTROLLER_OPTION,
+};
+
+static struct clk_hw * __init gs301_register_input(struct device_node *np,
+						   const char *name,
+						   const char *input)
+{
+	struct clk_hw *hw;
+
+	hw = clk_hw_register_fixed_factor_fwname(NULL, np, name, input,
+						 CLK_SET_RATE_PARENT, 1, 1);
+	if (IS_ERR(hw))
+		pr_err("%pOF: failed to register %s: %pe\n", np, input, hw);
+
+	return hw;
+}
+
+static void __init gs301_cmu_top_init(struct device_node *np)
+{
+	if (IS_ERR(gs301_register_input(np, TOP_OSCCLK, "oscclk")))
+		return;
+
+	exynos_arm64_register_cmu(NULL, np, &top_cmu_info);
+}
+
+CLK_OF_DECLARE(gs301_cmu_top, "google,gs301-cmu-top",
+	       gs301_cmu_top_init);
-- 
2.98.0

