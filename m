Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575828;
	b=PyFACFJXMgfq44xBrssB9u567oqhEn1WCDI8ojgFlLdL4WqbB7mBG6kyAFL4mwgs6dqN
	 0heYqTh0W2MbNHzM0/BZmDSY1xl/vqP5VoFe6P8sVAR6nalQ40jS7tlxJzC55c9jm2qqu
	 jB2E36QQWaAc6LoZBGXkxkRB6LOc3u+4sBdgmqDlYGPN61nA8yL1VZSs6VSKjFjssGHH/
	 /Ffh0igY+iGWTXZei4d86y8uUIleovbhZTyhLqHOt2Gr86Wklp3/dBV3NKd2PkyuA+UN4
	 oHxKUIU6ZnIM9zQPlymjTm4CcSGhM3TROksckHwPUpkfsaKYJrwm0k8cGsVHwzZmtXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575828;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bHXVQxwIHqEizEhwbEdq9g/varFw9AtRrOgM41Ujdxs=;
	b=YJlBogDU6vRN8pMcZB4kcCzhpB4qORLN5xGg8bEqrNkYCXivT84vS7kacuc2BAh5l6ku
	 wb+9GoAOjH1wxeM7CBo9xSC7eCp4p2ZehBQWixxAKHzcnNNT6ZBWjjjgw4BUko48T3kkF
	 sBc6b6a4U+51xype4lEEm12uwxS50po0RYgbAFgKWzwzETBAHHriopmd9DAquy6a3ZF5F
	 erUNDUbSiomi46IB0zbwoWrAIywjiOC2rV05rmUsV6Z0xOvUX0gFQY44GPSkLEKd77BmW
	 EZm8E9xNbuZvDDePLNnSbBL/e4lvq/iKEmcIhJ1DBYjPu6iEeRzOkbT8YTUHpd9/8LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TwwIboZq;
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FF0F606A6B0
	for <linux-watchdog@vger.kernel.org>; Tue, 29 Dec 2026 20:23:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FF0F606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TwwIboZq
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-5603e0fe3bcso75132841cf.1
        for <linux-watchdog@vger.kernel.org>; Tue, 29 Dec 2026 12:23:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575826; x=1799180626; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bHXVQxwIHqEizEhwbEdq9g/varFw9AtRrOgM41Ujdxs=;
        b=TwwIboZq0fnR8LbItrsgKc0WjUtYR93u3LZ1YmPZkxoQ8ypSwIq9jB4EjI1CbqXjSE
         TjA62+6qk2ulGG9IRDvvd1KGu/6aXZJXWO28iILw1twUIpn55ih8Ch1BFalsQvjwmIQD
         l1P480p2NPI8XW56o8bHzt0Y9bEr373iWicxBsuj083iS4JFzA8KGTQTFTuHWRlnTHPl
         wKCwuG/85hk9inLndAi+dQnOCoLorzS8NiXCTLxL/J/Ke4Rs7LdFNkPFosqJqrVzp6Ow
         c6+DJIEmmARva88dNWDgQOmDN+oqFRr30ivoqT1tTBNqssTnWjwg7OPKePqJq0wUWHQh
         aiZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575826; x=1799180626;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bHXVQxwIHqEizEhwbEdq9g/varFw9AtRrOgM41Ujdxs=;
        b=PD5jvXQD0cjtZCY/sZ5R0wqFCgfNXNxhe33JcWi8cuUTEMudoElpeAzorSg5nxtWZJ
         5osNjAyA1K6Q4EE5cRjsSjJtr464J0P5mVoyQzH2KmKMxCpGQFK0K7CLbIjd9TTw9Mj3
         jgzSlA7ynNMIJyLBfq1WNO6gKOvihV5+SAbSphvQwd1HbhViMI1RBVtpVsu9/qzn7uJp
         u6zYSJG+CVdSAz/lU8MjBIrneCA6koBjG+YvWSwZ4uEYPtB22mhvNDaE5Zz1UmWR8x3C
         NgRrbfeIFd/BueWHR8CkvdRZ4IXl4FbcxEzYpaflLQXQQXCUamtvX4DE/RVNhYdMC8Z9
         381A==
X-Forwarded-Encrypted: i=1; AL+hErFx1J6SWo18trfz46JfF4MMVF0szCeX0eMWDl0WJ/LULtgkfXBkTVqupyR4uI8kfW8uQx2xDBIiQpCmZoChaw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGvpUjZRIpM3cnEaNuMez3vpj49PbkfumFDq4DZ7HRt0eUjnEaV
	uSsV7zDyFSvzGotMEG13Ptshso+Cy28RUJvGnHnxdyUjC+EUWECI5DmJ
X-Gm-Gg: AZFdTZdpu0+bBd7w4+2+Ag0Qd25mEWtBNXUvkOPW68e+it0mLy2+vv1K2gU3gLI2opL
	4f6oKa4GhWiT8ZQa8NAaBO0LhcDQYa9BbflcQSu7czdZjuwWy05CBIUl6II24pd7n3t0fh4WsMj
	GRHacV6keH/rZnbjWv1BOYdXA3bu6RCVB2Mk1ONF89e7x89A0su0iUAm4ID72Ge5xaT8ahgaM63
	/0UsvtOnZ3MybACQNjR079g6hwE+dWdrg6UhV6CV3l/276A216p1WPToAJtszlIFtX9gdagTyvD
	wPShycqQ2pokycYOL1bkVhOKd8/ZZVgvdOmuWAopqd8buxNfcjQE/zNEI1uGQ+fLAMWzMNcqHG2
	JCBTtYtU/tGv2acKIjYIITQ03MJ0DqI9x/1q2r9oVH6FNul1hJlRiEWa+JyHstV7Q9cgO/ucQTS
	JvHBlmbhH3GTy5pnWBtuYaPO48nCQFTgODT8vVPictdnzR68OjcdNGGqx17lApUGO9e6axPR51J
	Q9uYjWJ9dK0oNJMIrdDCW+PoqKnZr2VZaqQLod+kxQ/5WthKb86D8wwcJIo+omqdk8dz38qxCcP
	iwm6CwMmGmZGAijng4QpJBPXOnA7zZevY09xGOHsp2Xq+lGJ/YvcncGutY2TCcQsnspw/iZ2lzp
	wj3SfPQ4tKWigzJWqMpBzEKWvD5IK103ecyqYJGvMst/k0tWG3a+BNhl6MSKa
X-Received: by 2002:a05:622a:14d2:b0:560:6fab:3579 with SMTP id d75a77b69052e-5608f48602cmr401681141cf.54.1798575826329;
        Tue, 29 Dec 2026 12:23:46 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5607c73cae7sm230888251cf.20.2026.12.29.12.23.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:23:45 -0800 (PST)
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
Subject: [PATCH 08/12] clk: samsung: gs301: Add CMU_MISC support
Date: Tue, 29 Dec 2026 15:19:51 -0500
Message-ID: <20261229201955.731569-9-trijalsaha2012@gmail.com>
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

Register the clocks of the MISC block, which include those of the
watchdogs, OTP, GIC and MCT. Use the bus, sss and oscclk inputs from the
device tree. Register the provider during clock init so it is available
when MCT support is added.

Save and restore the user muxes, Q-channels, clock output and controller
option in system sleep, like the vendor's kernel does, and DRCG and MEMCLK
in the SYSREG of the block. The dividers and gates keep their settings.

Tested-by: Arjun Talekar <arjun22talekar@gmail.com> # Google Pixel 8, Tensor G3 (gs301)
Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 drivers/clk/samsung/clk-gs301.c | 666 ++++++++++++++++++++++++++++++++
 1 file changed, 666 insertions(+)

diff --git a/drivers/clk/samsung/clk-gs301.c b/drivers/clk/samsung/clk-gs301.c
index 3ec44821d64c..088b72b00d8f 100644
--- a/drivers/clk/samsung/clk-gs301.c
+++ b/drivers/clk/samsung/clk-gs301.c
@@ -18,6 +18,7 @@
 
 #define CLKS_NR_TOP	(CLK_GOUT_CMU_TPU_TPUCTL + 1)
 #define CLKS_NR_APM	(CLK_APM_PLL_DIV16_APM + 1)
+#define CLKS_NR_MISC	(CLK_GOUT_MISC_XIU_D0_MISC_ACLK + 1)
 
 #define GS301_GATE_DBG_OFFSET	0x4000
 #define GS301_DRCG_EN_OFFSET	0x0104
@@ -25,6 +26,9 @@
 
 #define TOP_OSCCLK		"gs301_top_oscclk"
 #define APM_OSCCLK		"gs301_apm_oscclk"
+#define MISC_OSCCLK		"gs301_misc_oscclk"
+#define MISC_BUS		"gs301_misc_bus"
+#define MISC_SSS		"gs301_misc_sss"
 
 static const unsigned long drcg_memclk_sysreg[] __initconst = {
 	GS301_DRCG_EN_OFFSET,
@@ -2126,3 +2130,665 @@ static void __init gs301_cmu_apm_init(struct device_node *np)
 
 CLK_OF_DECLARE(gs301_cmu_apm, "google,gs301-cmu-apm",
 	       gs301_cmu_apm_init);
+
+/* Register offset definitions for CMU_MISC (0x10010000) */
+#define PLL_CON0_MUX_CLKCMU_MISC_NOC_USER				0x0600
+#define PLL_CON0_MUX_CLKCMU_MISC_SC_USER				0x0610
+#define MISC_CMU_MISC_CONTROLLER_OPTION					0x0800
+#define CLKOUT_CON_BLK_MISC_CMU_MISC_CLKOUT0				0x0810
+#define CLK_CON_DIV_DIV_CLK_MISC_GIC					0x1800
+#define CLK_CON_DIV_DIV_CLK_MISC_GIC_LH					0x1804
+#define CLK_CON_DIV_DIV_CLK_MISC_NOCP					0x1808
+#define CLK_CON_DIV_DIV_CLK_MISC_NOCP_LH				0x180c
+#define CLK_CON_GAT_CLK_BLK_MISC_UID_BLK_MISC_FRC_OTP_DESERIAL_IPCLKPORT_I_CLK	0x2000
+#define CLK_CON_GAT_CLK_BLK_MISC_UID_LH_AST_MI_L_ICC_CLUSTER0_GIC_IPCLKPORT_I_CLK	0x2004
+#define CLK_CON_GAT_CLK_BLK_MISC_UID_LH_AST_MI_L_IRI_GIC_CLUSTER0_CD_IPCLKPORT_I_CLK	0x2008
+#define CLK_CON_GAT_CLK_BLK_MISC_UID_LH_AST_SI_L_ICC_CLUSTER0_GIC_CU_IPCLKPORT_I_CLK	0x200c
+#define CLK_CON_GAT_CLK_BLK_MISC_UID_LH_AST_SI_L_IRI_GIC_CLUSTER0_IPCLKPORT_I_CLK	0x2010
+#define CLK_CON_GAT_CLK_BLK_MISC_UID_LH_AXI_SI_P_MISC_CU_IPCLKPORT_I_CLK	0x2014
+#define CLK_CON_GAT_CLK_BLK_MISC_UID_LH_AXI_SI_P_MISC_GIC_CU_IPCLKPORT_I_CLK	0x2018
+#define CLK_CON_GAT_CLK_BLK_MISC_UID_MCT_SUB_IPCLKPORT_PCLK		0x201c
+#define CLK_CON_GAT_CLK_BLK_MISC_UID_MCT_V41_IPCLKPORT_I_PCLK		0x2020
+#define CLK_CON_GAT_CLK_BLK_MISC_UID_MISC_CMU_MISC_IPCLKPORT_PCLK	0x2024
+#define CLK_CON_GAT_CLK_BLK_MISC_UID_OTP_CON_BIRA_IPCLKPORT_I_OSCCLK	0x2028
+#define CLK_CON_GAT_CLK_BLK_MISC_UID_OTP_CON_BISR_IPCLKPORT_I_OSCCLK	0x202c
+#define CLK_CON_GAT_CLK_BLK_MISC_UID_OTP_CON_BISR_IPCLKPORT_PCLK	0x2030
+#define CLK_CON_GAT_CLK_BLK_MISC_UID_OTP_CON_TOP_IPCLKPORT_I_OSCCLK	0x2034
+#define CLK_CON_GAT_CLK_BLK_MISC_UID_PDMA1_IPCLKPORT_ACLK		0x2038
+#define CLK_CON_GAT_CLK_BLK_MISC_UID_QE_PDMA1_IPCLKPORT_ACLK		0x203c
+#define CLK_CON_GAT_CLK_BLK_MISC_UID_QE_PDMA1_IPCLKPORT_PCLK		0x2040
+#define CLK_CON_GAT_CLK_BLK_MISC_UID_QE_SPDMA1_IPCLKPORT_ACLK		0x2044
+#define CLK_CON_GAT_CLK_BLK_MISC_UID_QE_SPDMA1_IPCLKPORT_PCLK		0x2048
+#define CLK_CON_GAT_CLK_BLK_MISC_UID_RSTNSYNC_CLK_MISC_OSCCLK_IPCLKPORT_CLK	0x204c
+#define CLK_CON_GAT_CLK_BLK_MISC_UID_RSTNSYNC_SR_CLK_MISC_GIC_IPCLKPORT_CLK	0x2050
+#define CLK_CON_GAT_CLK_BLK_MISC_UID_RSTNSYNC_SR_CLK_MISC_GIC_LH_IPCLKPORT_CLK	0x2054
+#define CLK_CON_GAT_CLK_BLK_MISC_UID_RSTNSYNC_SR_CLK_MISC_NOCD_IPCLKPORT_CLK	0x2058
+#define CLK_CON_GAT_CLK_BLK_MISC_UID_RSTNSYNC_SR_CLK_MISC_NOCP_IPCLKPORT_CLK	0x205c
+#define CLK_CON_GAT_CLK_BLK_MISC_UID_RSTNSYNC_SR_CLK_MISC_NOCP_LH_IPCLKPORT_CLK	0x2060
+#define CLK_CON_GAT_CLK_BLK_MISC_UID_RSTNSYNC_SR_CLK_MISC_OSCCLK_IPCLKPORT_CLK	0x2064
+#define CLK_CON_GAT_CLK_BLK_MISC_UID_RSTNSYNC_SR_CLK_MISC_SC_IPCLKPORT_CLK	0x2068
+#define CLK_CON_GAT_CLK_BLK_MISC_UID_SC_IPCLKPORT_I_ACLK		0x206c
+#define CLK_CON_GAT_CLK_BLK_MISC_UID_SLH_AXI_MI_P_MISC_GIC_IPCLKPORT_I_CLK	0x2070
+#define CLK_CON_GAT_CLK_BLK_MISC_UID_SLH_AXI_MI_P_MISC_IPCLKPORT_I_CLK	0x2074
+#define CLK_CON_GAT_CLK_BLK_MISC_UID_SPDMA1_IPCLKPORT_ACLK		0x2078
+#define CLK_CON_GAT_CLK_BLK_MISC_UID_SSMT_PDMA1_IPCLKPORT_ACLK		0x207c
+#define CLK_CON_GAT_CLK_BLK_MISC_UID_SSMT_PDMA1_IPCLKPORT_PCLK		0x2080
+#define CLK_CON_GAT_CLK_BLK_MISC_UID_SSMT_SPDMA1_IPCLKPORT_ACLK		0x2084
+#define CLK_CON_GAT_CLK_BLK_MISC_UID_SSMT_SPDMA1_IPCLKPORT_PCLK		0x2088
+#define CLK_CON_GAT_CLK_BLK_MISC_UID_SYSMMU_S0_MISC_IPCLKPORT_CLK	0x208c
+#define CLK_CON_GAT_CLK_BLK_MISC_UID_XIU_D1_MISC_IPCLKPORT_ACLK		0x2090
+#define CLK_CON_GAT_GOUT_BLK_MISC_UID_AD_APB_DIT_IPCLKPORT_PCLKM	0x2094
+#define CLK_CON_GAT_GOUT_BLK_MISC_UID_AD_APB_PUF_IPCLKPORT_PCLKM	0x2098
+#define CLK_CON_GAT_GOUT_BLK_MISC_UID_DIT_IPCLKPORT_ICLKL2A		0x209c
+#define CLK_CON_GAT_GOUT_BLK_MISC_UID_D_TZPC_MISC_IPCLKPORT_PCLK	0x20a0
+#define CLK_CON_GAT_GOUT_BLK_MISC_UID_GIC_IPCLKPORT_GICCLK		0x20a4
+#define CLK_CON_GAT_GOUT_BLK_MISC_UID_GPC_MISC_IPCLKPORT_PCLK		0x20a8
+#define CLK_CON_GAT_GOUT_BLK_MISC_UID_LH_ACEL_SI_D_MISC_IPCLKPORT_I_CLK	0x20ac
+#define CLK_CON_GAT_GOUT_BLK_MISC_UID_LH_AST_MI_L_ICC_CLUSTER0_GIC_CU_IPCLKPORT_I_CLK	0x20b0
+#define CLK_CON_GAT_GOUT_BLK_MISC_UID_LH_AST_SI_L_IRI_GIC_CLUSTER0_CD_IPCLKPORT_I_CLK	0x20b4
+#define CLK_CON_GAT_GOUT_BLK_MISC_UID_LH_AXI_MI_ID_SC_IPCLKPORT_I_CLK	0x20b8
+#define CLK_CON_GAT_GOUT_BLK_MISC_UID_LH_AXI_MI_P_MISC_CU_IPCLKPORT_I_CLK	0x20bc
+#define CLK_CON_GAT_GOUT_BLK_MISC_UID_LH_AXI_MI_P_MISC_GIC_CU_IPCLKPORT_I_CLK	0x20c0
+#define CLK_CON_GAT_GOUT_BLK_MISC_UID_LH_AXI_SI_ID_SC_IPCLKPORT_I_CLK	0x20c4
+#define CLK_CON_GAT_GOUT_BLK_MISC_UID_MCT_IPCLKPORT_PCLK		0x20c8
+#define CLK_CON_GAT_GOUT_BLK_MISC_UID_OTP_CON_BIRA_IPCLKPORT_PCLK	0x20cc
+#define CLK_CON_GAT_GOUT_BLK_MISC_UID_OTP_CON_TOP_IPCLKPORT_PCLK	0x20d0
+#define CLK_CON_GAT_GOUT_BLK_MISC_UID_PDMA0_IPCLKPORT_ACLK		0x20d4
+#define CLK_CON_GAT_GOUT_BLK_MISC_UID_PPMU_MISC_IPCLKPORT_ACLK		0x20d8
+#define CLK_CON_GAT_GOUT_BLK_MISC_UID_PPMU_MISC_IPCLKPORT_PCLK		0x20dc
+#define CLK_CON_GAT_GOUT_BLK_MISC_UID_PUF_IPCLKPORT_I_CLK		0x20e0
+#define CLK_CON_GAT_GOUT_BLK_MISC_UID_QE_DIT_IPCLKPORT_ACLK		0x20e4
+#define CLK_CON_GAT_GOUT_BLK_MISC_UID_QE_DIT_IPCLKPORT_PCLK		0x20e8
+#define CLK_CON_GAT_GOUT_BLK_MISC_UID_QE_PDMA0_IPCLKPORT_ACLK		0x20ec
+#define CLK_CON_GAT_GOUT_BLK_MISC_UID_QE_PDMA0_IPCLKPORT_PCLK		0x20f0
+#define CLK_CON_GAT_GOUT_BLK_MISC_UID_QE_RTIC_IPCLKPORT_ACLK		0x20f4
+#define CLK_CON_GAT_GOUT_BLK_MISC_UID_QE_RTIC_IPCLKPORT_PCLK		0x20f8
+#define CLK_CON_GAT_GOUT_BLK_MISC_UID_QE_SC_IPCLKPORT_ACLK		0x20fc
+#define CLK_CON_GAT_GOUT_BLK_MISC_UID_QE_SC_IPCLKPORT_PCLK		0x2100
+#define CLK_CON_GAT_GOUT_BLK_MISC_UID_QE_SPDMA0_IPCLKPORT_ACLK		0x2104
+#define CLK_CON_GAT_GOUT_BLK_MISC_UID_QE_SPDMA0_IPCLKPORT_PCLK		0x2108
+#define CLK_CON_GAT_GOUT_BLK_MISC_UID_RSTNSYNC_CLK_MISC_GIC_IPCLKPORT_CLK	0x210c
+#define CLK_CON_GAT_GOUT_BLK_MISC_UID_RSTNSYNC_CLK_MISC_NOCD_IPCLKPORT_CLK	0x2110
+#define CLK_CON_GAT_GOUT_BLK_MISC_UID_RSTNSYNC_CLK_MISC_NOCP_IPCLKPORT_CLK	0x2114
+#define CLK_CON_GAT_GOUT_BLK_MISC_UID_RSTNSYNC_CLK_MISC_SC_IPCLKPORT_CLK	0x2118
+#define CLK_CON_GAT_GOUT_BLK_MISC_UID_RTIC_IPCLKPORT_I_ACLK		0x211c
+#define CLK_CON_GAT_GOUT_BLK_MISC_UID_RTIC_IPCLKPORT_I_PCLK		0x2120
+#define CLK_CON_GAT_GOUT_BLK_MISC_UID_SC_IPCLKPORT_I_PCLK		0x2124
+#define CLK_CON_GAT_GOUT_BLK_MISC_UID_SPDMA0_IPCLKPORT_ACLK		0x2128
+#define CLK_CON_GAT_GOUT_BLK_MISC_UID_SSMT_DIT_IPCLKPORT_ACLK		0x212c
+#define CLK_CON_GAT_GOUT_BLK_MISC_UID_SSMT_DIT_IPCLKPORT_PCLK		0x2130
+#define CLK_CON_GAT_GOUT_BLK_MISC_UID_SSMT_PDMA0_IPCLKPORT_ACLK		0x2134
+#define CLK_CON_GAT_GOUT_BLK_MISC_UID_SSMT_PDMA0_IPCLKPORT_PCLK		0x2138
+#define CLK_CON_GAT_GOUT_BLK_MISC_UID_SSMT_RTIC_IPCLKPORT_ACLK		0x213c
+#define CLK_CON_GAT_GOUT_BLK_MISC_UID_SSMT_RTIC_IPCLKPORT_PCLK		0x2140
+#define CLK_CON_GAT_GOUT_BLK_MISC_UID_SSMT_SC_IPCLKPORT_ACLK		0x2144
+#define CLK_CON_GAT_GOUT_BLK_MISC_UID_SSMT_SC_IPCLKPORT_PCLK		0x2148
+#define CLK_CON_GAT_GOUT_BLK_MISC_UID_SSMT_SPDMA0_IPCLKPORT_ACLK	0x214c
+#define CLK_CON_GAT_GOUT_BLK_MISC_UID_SSMT_SPDMA0_IPCLKPORT_PCLK	0x2150
+#define CLK_CON_GAT_GOUT_BLK_MISC_UID_SYSMMU_S0_PMMU0_MISC_IPCLKPORT_CLK	0x2154
+#define CLK_CON_GAT_GOUT_BLK_MISC_UID_SYSREG_MISC_IPCLKPORT_PCLK	0x2158
+#define CLK_CON_GAT_GOUT_BLK_MISC_UID_TMU_SUB_IPCLKPORT_PCLK		0x215c
+#define CLK_CON_GAT_GOUT_BLK_MISC_UID_TMU_TOP_IPCLKPORT_PCLK		0x2160
+#define CLK_CON_GAT_GOUT_BLK_MISC_UID_WDT_CLUSTER0_IPCLKPORT_PCLK	0x2164
+#define CLK_CON_GAT_GOUT_BLK_MISC_UID_WDT_CLUSTER1_IPCLKPORT_PCLK	0x2168
+#define CLK_CON_GAT_GOUT_BLK_MISC_UID_XIU_D0_MISC_IPCLKPORT_ACLK	0x216c
+#define DMYQCH_CON_PUF_QCH						0x3000
+#define QCH_CON_DIT_QCH							0x3040
+#define QCH_CON_D_TZPC_MISC_QCH						0x3044
+#define QCH_CON_GIC_QCH							0x3048
+#define QCH_CON_GPC_MISC_QCH						0x304c
+#define QCH_CON_LH_ACEL_SI_D_MISC_QCH					0x3050
+#define QCH_CON_LH_AST_MI_L_ICC_CLUSTER0_GIC_CU_QCH			0x3054
+#define QCH_CON_LH_AST_MI_L_ICC_CLUSTER0_GIC_QCH			0x3058
+#define QCH_CON_LH_AST_MI_L_IRI_GIC_CLUSTER0_CD_QCH			0x305c
+#define QCH_CON_LH_AST_SI_L_ICC_CLUSTER0_GIC_CU_QCH			0x3060
+#define QCH_CON_LH_AST_SI_L_IRI_GIC_CLUSTER0_CD_QCH			0x3064
+#define QCH_CON_LH_AST_SI_L_IRI_GIC_CLUSTER0_QCH			0x3068
+#define QCH_CON_LH_AXI_MI_ID_SC_QCH					0x306c
+#define QCH_CON_LH_AXI_MI_P_MISC_CU_QCH					0x3070
+#define QCH_CON_LH_AXI_MI_P_MISC_GIC_CU_QCH				0x3074
+#define QCH_CON_LH_AXI_SI_ID_SC_QCH					0x3078
+#define QCH_CON_LH_AXI_SI_P_MISC_CU_QCH					0x307c
+#define QCH_CON_LH_AXI_SI_P_MISC_GIC_CU_QCH				0x3080
+#define QCH_CON_MCT_QCH							0x3084
+#define QCH_CON_MCT_SUB_QCH						0x3088
+#define QCH_CON_MCT_V41_QCH						0x308c
+#define QCH_CON_MISC_CMU_MISC_QCH					0x3090
+#define QCH_CON_OTP_CON_BIRA_QCH					0x3094
+#define QCH_CON_OTP_CON_BISR_QCH					0x3098
+#define QCH_CON_OTP_CON_TOP_QCH						0x309c
+#define QCH_CON_PDMA0_QCH						0x30a0
+#define QCH_CON_PDMA1_QCH						0x30a4
+#define QCH_CON_PPMU_MISC_QCH						0x30a8
+#define QCH_CON_QE_DIT_QCH						0x30ac
+#define QCH_CON_QE_PDMA0_QCH						0x30b0
+#define QCH_CON_QE_PDMA1_QCH						0x30b4
+#define QCH_CON_QE_RTIC_QCH						0x30b8
+#define QCH_CON_QE_SC_QCH						0x30bc
+#define QCH_CON_QE_SPDMA0_QCH						0x30c0
+#define QCH_CON_QE_SPDMA1_QCH						0x30c4
+#define QCH_CON_RTIC_QCH						0x30c8
+#define QCH_CON_SC_QCH							0x30cc
+#define QCH_CON_SLH_AXI_MI_P_MISC_GIC_QCH				0x30d0
+#define QCH_CON_SLH_AXI_MI_P_MISC_QCH					0x30d4
+#define QCH_CON_SPDMA0_QCH						0x30d8
+#define QCH_CON_SPDMA1_QCH						0x30dc
+#define QCH_CON_SSMT_DIT_QCH						0x30e0
+#define QCH_CON_SSMT_PDMA0_QCH						0x30e4
+#define QCH_CON_SSMT_PDMA1_QCH						0x30e8
+#define QCH_CON_SSMT_RTIC_QCH						0x30ec
+#define QCH_CON_SSMT_SC_QCH						0x30f0
+#define QCH_CON_SSMT_SPDMA0_QCH						0x30f4
+#define QCH_CON_SSMT_SPDMA1_QCH						0x30f8
+#define QCH_CON_SYSMMU_S0_MISC_QCH					0x30fc
+#define QCH_CON_SYSMMU_S0_PMMU0_MISC_QCH				0x3100
+#define QCH_CON_SYSREG_MISC_QCH						0x3104
+#define QCH_CON_TMU_SUB_QCH						0x3108
+#define QCH_CON_TMU_TOP_QCH						0x310c
+#define QCH_CON_WDT_CLUSTER0_QCH					0x3110
+#define QCH_CON_WDT_CLUSTER1_QCH					0x3114
+
+static const unsigned long misc_clk_regs[] __initconst = {
+	PLL_CON0_MUX_CLKCMU_MISC_NOC_USER,
+	PLL_CON0_MUX_CLKCMU_MISC_SC_USER,
+	DMYQCH_CON_PUF_QCH,
+	QCH_CON_DIT_QCH,
+	QCH_CON_D_TZPC_MISC_QCH,
+	QCH_CON_GIC_QCH,
+	QCH_CON_GPC_MISC_QCH,
+	QCH_CON_LH_ACEL_SI_D_MISC_QCH,
+	QCH_CON_LH_AST_MI_L_ICC_CLUSTER0_GIC_CU_QCH,
+	QCH_CON_LH_AST_MI_L_ICC_CLUSTER0_GIC_QCH,
+	QCH_CON_LH_AST_MI_L_IRI_GIC_CLUSTER0_CD_QCH,
+	QCH_CON_LH_AST_SI_L_ICC_CLUSTER0_GIC_CU_QCH,
+	QCH_CON_LH_AST_SI_L_IRI_GIC_CLUSTER0_CD_QCH,
+	QCH_CON_LH_AST_SI_L_IRI_GIC_CLUSTER0_QCH,
+	QCH_CON_LH_AXI_MI_ID_SC_QCH,
+	QCH_CON_LH_AXI_MI_P_MISC_CU_QCH,
+	QCH_CON_LH_AXI_MI_P_MISC_GIC_CU_QCH,
+	QCH_CON_LH_AXI_SI_ID_SC_QCH,
+	QCH_CON_LH_AXI_SI_P_MISC_CU_QCH,
+	QCH_CON_LH_AXI_SI_P_MISC_GIC_CU_QCH,
+	QCH_CON_MCT_QCH,
+	QCH_CON_MCT_SUB_QCH,
+	QCH_CON_MCT_V41_QCH,
+	QCH_CON_MISC_CMU_MISC_QCH,
+	QCH_CON_OTP_CON_BIRA_QCH,
+	QCH_CON_OTP_CON_BISR_QCH,
+	QCH_CON_OTP_CON_TOP_QCH,
+	QCH_CON_PDMA0_QCH,
+	QCH_CON_PDMA1_QCH,
+	QCH_CON_PPMU_MISC_QCH,
+	QCH_CON_QE_DIT_QCH,
+	QCH_CON_QE_PDMA0_QCH,
+	QCH_CON_QE_PDMA1_QCH,
+	QCH_CON_QE_RTIC_QCH,
+	QCH_CON_QE_SC_QCH,
+	QCH_CON_QE_SPDMA0_QCH,
+	QCH_CON_QE_SPDMA1_QCH,
+	QCH_CON_RTIC_QCH,
+	QCH_CON_SC_QCH,
+	QCH_CON_SLH_AXI_MI_P_MISC_GIC_QCH,
+	QCH_CON_SLH_AXI_MI_P_MISC_QCH,
+	QCH_CON_SPDMA0_QCH,
+	QCH_CON_SPDMA1_QCH,
+	QCH_CON_SSMT_DIT_QCH,
+	QCH_CON_SSMT_PDMA0_QCH,
+	QCH_CON_SSMT_PDMA1_QCH,
+	QCH_CON_SSMT_RTIC_QCH,
+	QCH_CON_SSMT_SC_QCH,
+	QCH_CON_SSMT_SPDMA0_QCH,
+	QCH_CON_SSMT_SPDMA1_QCH,
+	QCH_CON_SYSMMU_S0_MISC_QCH,
+	QCH_CON_SYSMMU_S0_PMMU0_MISC_QCH,
+	QCH_CON_SYSREG_MISC_QCH,
+	QCH_CON_TMU_SUB_QCH,
+	QCH_CON_TMU_TOP_QCH,
+	QCH_CON_WDT_CLUSTER0_QCH,
+	QCH_CON_WDT_CLUSTER1_QCH,
+	CLKOUT_CON_BLK_MISC_CMU_MISC_CLKOUT0,
+	MISC_CMU_MISC_CONTROLLER_OPTION,
+};
+
+PNAME(mout_misc_noc_user_p)		= { MISC_OSCCLK, MISC_BUS };
+PNAME(mout_misc_sc_user_p)		= { MISC_OSCCLK, MISC_SSS };
+
+static const struct samsung_mux_clock misc_mux_clks[] __initconst = {
+	MUX(CLK_MOUT_MISC_NOC_USER, "mout_misc_noc_user", mout_misc_noc_user_p,
+	    PLL_CON0_MUX_CLKCMU_MISC_NOC_USER, 4, 1),
+	MUX(CLK_MOUT_MISC_SC_USER, "mout_misc_sc_user", mout_misc_sc_user_p,
+	    PLL_CON0_MUX_CLKCMU_MISC_SC_USER, 4, 1),
+};
+
+static const struct samsung_div_clock misc_div_clks[] __initconst = {
+	DIV(CLK_DOUT_MISC_GIC, "dout_misc_gic", "mout_misc_noc_user",
+	    CLK_CON_DIV_DIV_CLK_MISC_GIC, 0, 3),
+	DIV(CLK_DOUT_MISC_GIC_LH, "dout_misc_gic_lh", "dout_misc_gic",
+	    CLK_CON_DIV_DIV_CLK_MISC_GIC_LH, 0, 3),
+	DIV(CLK_DOUT_MISC_NOCP, "dout_misc_nocp", "mout_misc_noc_user",
+	    CLK_CON_DIV_DIV_CLK_MISC_NOCP, 0, 3),
+	DIV(CLK_DOUT_MISC_NOCP_LH, "dout_misc_nocp_lh", "dout_misc_nocp",
+	    CLK_CON_DIV_DIV_CLK_MISC_NOCP_LH, 0, 3),
+};
+
+static const struct samsung_gate_clock misc_gate_clks[] __initconst = {
+	GATE(CLK_GOUT_MISC_BLK_MISC_FRC_OTP_DESERIAL_I_CLK,
+	     "gout_misc_blk_misc_frc_otp_deserial_i_clk", MISC_OSCCLK,
+	     CLK_CON_GAT_CLK_BLK_MISC_UID_BLK_MISC_FRC_OTP_DESERIAL_IPCLKPORT_I_CLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_LH_AST_MI_L_ICC_CLUSTER0_GIC_I_CLK,
+	     "gout_misc_lh_ast_mi_l_icc_cluster0_gic_i_clk",
+	     "dout_misc_gic_lh",
+	     CLK_CON_GAT_CLK_BLK_MISC_UID_LH_AST_MI_L_ICC_CLUSTER0_GIC_IPCLKPORT_I_CLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_LH_AST_MI_L_IRI_GIC_CLUSTER0_CD_I_CLK,
+	     "gout_misc_lh_ast_mi_l_iri_gic_cluster0_cd_i_clk",
+	     "dout_misc_gic_lh",
+	     CLK_CON_GAT_CLK_BLK_MISC_UID_LH_AST_MI_L_IRI_GIC_CLUSTER0_CD_IPCLKPORT_I_CLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_LH_AST_SI_L_ICC_CLUSTER0_GIC_CU_I_CLK,
+	     "gout_misc_lh_ast_si_l_icc_cluster0_gic_cu_i_clk",
+	     "dout_misc_gic_lh",
+	     CLK_CON_GAT_CLK_BLK_MISC_UID_LH_AST_SI_L_ICC_CLUSTER0_GIC_CU_IPCLKPORT_I_CLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_LH_AST_SI_L_IRI_GIC_CLUSTER0_I_CLK,
+	     "gout_misc_lh_ast_si_l_iri_gic_cluster0_i_clk",
+	     "dout_misc_gic_lh",
+	     CLK_CON_GAT_CLK_BLK_MISC_UID_LH_AST_SI_L_IRI_GIC_CLUSTER0_IPCLKPORT_I_CLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_LH_AXI_SI_P_MISC_CU_I_CLK,
+	     "gout_misc_lh_axi_si_p_misc_cu_i_clk", "dout_misc_nocp_lh",
+	     CLK_CON_GAT_CLK_BLK_MISC_UID_LH_AXI_SI_P_MISC_CU_IPCLKPORT_I_CLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_LH_AXI_SI_P_MISC_GIC_CU_I_CLK,
+	     "gout_misc_lh_axi_si_p_misc_gic_cu_i_clk", "dout_misc_gic_lh",
+	     CLK_CON_GAT_CLK_BLK_MISC_UID_LH_AXI_SI_P_MISC_GIC_CU_IPCLKPORT_I_CLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_MCT_SUB_PCLK, "gout_misc_mct_sub_pclk",
+	     "dout_misc_nocp",
+	     CLK_CON_GAT_CLK_BLK_MISC_UID_MCT_SUB_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_MCT_V41_I_PCLK, "gout_misc_mct_v41_i_pclk",
+	     "dout_misc_nocp",
+	     CLK_CON_GAT_CLK_BLK_MISC_UID_MCT_V41_IPCLKPORT_I_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_MISC_CMU_MISC_PCLK, "gout_misc_misc_cmu_misc_pclk",
+	     "dout_misc_nocp",
+	     CLK_CON_GAT_CLK_BLK_MISC_UID_MISC_CMU_MISC_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_OTP_CON_BIRA_I_OSCCLK,
+	     "gout_misc_otp_con_bira_i_oscclk", MISC_OSCCLK,
+	     CLK_CON_GAT_CLK_BLK_MISC_UID_OTP_CON_BIRA_IPCLKPORT_I_OSCCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_OTP_CON_BISR_I_OSCCLK,
+	     "gout_misc_otp_con_bisr_i_oscclk", MISC_OSCCLK,
+	     CLK_CON_GAT_CLK_BLK_MISC_UID_OTP_CON_BISR_IPCLKPORT_I_OSCCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_OTP_CON_BISR_PCLK, "gout_misc_otp_con_bisr_pclk",
+	     "dout_misc_nocp",
+	     CLK_CON_GAT_CLK_BLK_MISC_UID_OTP_CON_BISR_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_OTP_CON_TOP_I_OSCCLK,
+	     "gout_misc_otp_con_top_i_oscclk", MISC_OSCCLK,
+	     CLK_CON_GAT_CLK_BLK_MISC_UID_OTP_CON_TOP_IPCLKPORT_I_OSCCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_PDMA1_ACLK, "gout_misc_pdma1_aclk",
+	     "mout_misc_noc_user",
+	     CLK_CON_GAT_CLK_BLK_MISC_UID_PDMA1_IPCLKPORT_ACLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_QE_PDMA1_ACLK, "gout_misc_qe_pdma1_aclk",
+	     "mout_misc_noc_user",
+	     CLK_CON_GAT_CLK_BLK_MISC_UID_QE_PDMA1_IPCLKPORT_ACLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_QE_PDMA1_PCLK, "gout_misc_qe_pdma1_pclk",
+	     "dout_misc_nocp",
+	     CLK_CON_GAT_CLK_BLK_MISC_UID_QE_PDMA1_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_QE_SPDMA1_ACLK, "gout_misc_qe_spdma1_aclk",
+	     "mout_misc_noc_user",
+	     CLK_CON_GAT_CLK_BLK_MISC_UID_QE_SPDMA1_IPCLKPORT_ACLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_QE_SPDMA1_PCLK, "gout_misc_qe_spdma1_pclk",
+	     "dout_misc_nocp",
+	     CLK_CON_GAT_CLK_BLK_MISC_UID_QE_SPDMA1_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_CLK_MISC_OSCCLK_CLK, "gout_misc_clk_misc_oscclk_clk",
+	     MISC_OSCCLK,
+	     CLK_CON_GAT_CLK_BLK_MISC_UID_RSTNSYNC_CLK_MISC_OSCCLK_IPCLKPORT_CLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_SR_CLK_MISC_GIC_CLK, "gout_misc_sr_clk_misc_gic_clk",
+	     "dout_misc_gic",
+	     CLK_CON_GAT_CLK_BLK_MISC_UID_RSTNSYNC_SR_CLK_MISC_GIC_IPCLKPORT_CLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_SR_CLK_MISC_GIC_LH_CLK,
+	     "gout_misc_sr_clk_misc_gic_lh_clk", "dout_misc_gic_lh",
+	     CLK_CON_GAT_CLK_BLK_MISC_UID_RSTNSYNC_SR_CLK_MISC_GIC_LH_IPCLKPORT_CLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_SR_CLK_MISC_NOCD_CLK,
+	     "gout_misc_sr_clk_misc_nocd_clk", "mout_misc_noc_user",
+	     CLK_CON_GAT_CLK_BLK_MISC_UID_RSTNSYNC_SR_CLK_MISC_NOCD_IPCLKPORT_CLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_SR_CLK_MISC_NOCP_CLK,
+	     "gout_misc_sr_clk_misc_nocp_clk", "dout_misc_nocp",
+	     CLK_CON_GAT_CLK_BLK_MISC_UID_RSTNSYNC_SR_CLK_MISC_NOCP_IPCLKPORT_CLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_SR_CLK_MISC_NOCP_LH_CLK,
+	     "gout_misc_sr_clk_misc_nocp_lh_clk", "dout_misc_nocp_lh",
+	     CLK_CON_GAT_CLK_BLK_MISC_UID_RSTNSYNC_SR_CLK_MISC_NOCP_LH_IPCLKPORT_CLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_SR_CLK_MISC_OSCCLK_CLK,
+	     "gout_misc_sr_clk_misc_oscclk_clk", MISC_OSCCLK,
+	     CLK_CON_GAT_CLK_BLK_MISC_UID_RSTNSYNC_SR_CLK_MISC_OSCCLK_IPCLKPORT_CLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_SR_CLK_MISC_SC_CLK, "gout_misc_sr_clk_misc_sc_clk",
+	     "mout_misc_sc_user",
+	     CLK_CON_GAT_CLK_BLK_MISC_UID_RSTNSYNC_SR_CLK_MISC_SC_IPCLKPORT_CLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_SC_I_ACLK, "gout_misc_sc_i_aclk",
+	     "mout_misc_sc_user",
+	     CLK_CON_GAT_CLK_BLK_MISC_UID_SC_IPCLKPORT_I_ACLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_SLH_AXI_MI_P_MISC_GIC_I_CLK,
+	     "gout_misc_slh_axi_mi_p_misc_gic_i_clk", "dout_misc_gic_lh",
+	     CLK_CON_GAT_CLK_BLK_MISC_UID_SLH_AXI_MI_P_MISC_GIC_IPCLKPORT_I_CLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_SLH_AXI_MI_P_MISC_I_CLK,
+	     "gout_misc_slh_axi_mi_p_misc_i_clk", "dout_misc_nocp_lh",
+	     CLK_CON_GAT_CLK_BLK_MISC_UID_SLH_AXI_MI_P_MISC_IPCLKPORT_I_CLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_SPDMA1_ACLK, "gout_misc_spdma1_aclk",
+	     "mout_misc_noc_user",
+	     CLK_CON_GAT_CLK_BLK_MISC_UID_SPDMA1_IPCLKPORT_ACLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_SSMT_PDMA1_ACLK, "gout_misc_ssmt_pdma1_aclk",
+	     "mout_misc_noc_user",
+	     CLK_CON_GAT_CLK_BLK_MISC_UID_SSMT_PDMA1_IPCLKPORT_ACLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_SSMT_PDMA1_PCLK, "gout_misc_ssmt_pdma1_pclk",
+	     "dout_misc_nocp",
+	     CLK_CON_GAT_CLK_BLK_MISC_UID_SSMT_PDMA1_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_SSMT_SPDMA1_ACLK, "gout_misc_ssmt_spdma1_aclk",
+	     "mout_misc_noc_user",
+	     CLK_CON_GAT_CLK_BLK_MISC_UID_SSMT_SPDMA1_IPCLKPORT_ACLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_SSMT_SPDMA1_PCLK, "gout_misc_ssmt_spdma1_pclk",
+	     "dout_misc_nocp",
+	     CLK_CON_GAT_CLK_BLK_MISC_UID_SSMT_SPDMA1_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_SYSMMU_S0_MISC_CLK, "gout_misc_sysmmu_s0_misc_clk",
+	     "mout_misc_noc_user",
+	     CLK_CON_GAT_CLK_BLK_MISC_UID_SYSMMU_S0_MISC_IPCLKPORT_CLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_XIU_D1_MISC_ACLK, "gout_misc_xiu_d1_misc_aclk",
+	     "mout_misc_noc_user",
+	     CLK_CON_GAT_CLK_BLK_MISC_UID_XIU_D1_MISC_IPCLKPORT_ACLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_AD_APB_DIT_PCLKM, "gout_misc_ad_apb_dit_pclkm",
+	     "mout_misc_noc_user",
+	     CLK_CON_GAT_GOUT_BLK_MISC_UID_AD_APB_DIT_IPCLKPORT_PCLKM,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_AD_APB_PUF_PCLKM, "gout_misc_ad_apb_puf_pclkm",
+	     "mout_misc_sc_user",
+	     CLK_CON_GAT_GOUT_BLK_MISC_UID_AD_APB_PUF_IPCLKPORT_PCLKM,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_DIT_ICLKL2A, "gout_misc_dit_iclkl2a",
+	     "mout_misc_noc_user",
+	     CLK_CON_GAT_GOUT_BLK_MISC_UID_DIT_IPCLKPORT_ICLKL2A,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_D_TZPC_MISC_PCLK, "gout_misc_d_tzpc_misc_pclk",
+	     "dout_misc_nocp",
+	     CLK_CON_GAT_GOUT_BLK_MISC_UID_D_TZPC_MISC_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_GIC_GICCLK, "gout_misc_gic_gicclk", "dout_misc_gic",
+	     CLK_CON_GAT_GOUT_BLK_MISC_UID_GIC_IPCLKPORT_GICCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_GPC_MISC_PCLK, "gout_misc_gpc_misc_pclk",
+	     "dout_misc_nocp",
+	     CLK_CON_GAT_GOUT_BLK_MISC_UID_GPC_MISC_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_LH_ACEL_SI_D_MISC_I_CLK,
+	     "gout_misc_lh_acel_si_d_misc_i_clk", "mout_misc_noc_user",
+	     CLK_CON_GAT_GOUT_BLK_MISC_UID_LH_ACEL_SI_D_MISC_IPCLKPORT_I_CLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_LH_AST_MI_L_ICC_CLUSTER0_GIC_CU_I_CLK,
+	     "gout_misc_lh_ast_mi_l_icc_cluster0_gic_cu_i_clk",
+	     "dout_misc_gic",
+	     CLK_CON_GAT_GOUT_BLK_MISC_UID_LH_AST_MI_L_ICC_CLUSTER0_GIC_CU_IPCLKPORT_I_CLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_LH_AST_SI_L_IRI_GIC_CLUSTER0_CD_I_CLK,
+	     "gout_misc_lh_ast_si_l_iri_gic_cluster0_cd_i_clk",
+	     "dout_misc_gic",
+	     CLK_CON_GAT_GOUT_BLK_MISC_UID_LH_AST_SI_L_IRI_GIC_CLUSTER0_CD_IPCLKPORT_I_CLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_LH_AXI_MI_ID_SC_I_CLK,
+	     "gout_misc_lh_axi_mi_id_sc_i_clk", "mout_misc_noc_user",
+	     CLK_CON_GAT_GOUT_BLK_MISC_UID_LH_AXI_MI_ID_SC_IPCLKPORT_I_CLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_LH_AXI_MI_P_MISC_CU_I_CLK,
+	     "gout_misc_lh_axi_mi_p_misc_cu_i_clk", "dout_misc_nocp",
+	     CLK_CON_GAT_GOUT_BLK_MISC_UID_LH_AXI_MI_P_MISC_CU_IPCLKPORT_I_CLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_LH_AXI_MI_P_MISC_GIC_CU_I_CLK,
+	     "gout_misc_lh_axi_mi_p_misc_gic_cu_i_clk", "dout_misc_gic",
+	     CLK_CON_GAT_GOUT_BLK_MISC_UID_LH_AXI_MI_P_MISC_GIC_CU_IPCLKPORT_I_CLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_LH_AXI_SI_ID_SC_I_CLK,
+	     "gout_misc_lh_axi_si_id_sc_i_clk", "mout_misc_sc_user",
+	     CLK_CON_GAT_GOUT_BLK_MISC_UID_LH_AXI_SI_ID_SC_IPCLKPORT_I_CLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_MCT_PCLK, "gout_misc_mct_pclk", "dout_misc_nocp",
+	     CLK_CON_GAT_GOUT_BLK_MISC_UID_MCT_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_OTP_CON_BIRA_PCLK, "gout_misc_otp_con_bira_pclk",
+	     "dout_misc_nocp",
+	     CLK_CON_GAT_GOUT_BLK_MISC_UID_OTP_CON_BIRA_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_OTP_CON_TOP_PCLK, "gout_misc_otp_con_top_pclk",
+	     "dout_misc_nocp",
+	     CLK_CON_GAT_GOUT_BLK_MISC_UID_OTP_CON_TOP_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_PDMA0_ACLK, "gout_misc_pdma0_aclk",
+	     "mout_misc_noc_user",
+	     CLK_CON_GAT_GOUT_BLK_MISC_UID_PDMA0_IPCLKPORT_ACLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_PPMU_MISC_ACLK, "gout_misc_ppmu_misc_aclk",
+	     "mout_misc_noc_user",
+	     CLK_CON_GAT_GOUT_BLK_MISC_UID_PPMU_MISC_IPCLKPORT_ACLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_PPMU_MISC_PCLK, "gout_misc_ppmu_misc_pclk",
+	     "dout_misc_nocp",
+	     CLK_CON_GAT_GOUT_BLK_MISC_UID_PPMU_MISC_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_PUF_I_CLK, "gout_misc_puf_i_clk",
+	     "mout_misc_sc_user",
+	     CLK_CON_GAT_GOUT_BLK_MISC_UID_PUF_IPCLKPORT_I_CLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_QE_DIT_ACLK, "gout_misc_qe_dit_aclk",
+	     "mout_misc_noc_user",
+	     CLK_CON_GAT_GOUT_BLK_MISC_UID_QE_DIT_IPCLKPORT_ACLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_QE_DIT_PCLK, "gout_misc_qe_dit_pclk",
+	     "dout_misc_nocp",
+	     CLK_CON_GAT_GOUT_BLK_MISC_UID_QE_DIT_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_QE_PDMA0_ACLK, "gout_misc_qe_pdma0_aclk",
+	     "mout_misc_noc_user",
+	     CLK_CON_GAT_GOUT_BLK_MISC_UID_QE_PDMA0_IPCLKPORT_ACLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_QE_PDMA0_PCLK, "gout_misc_qe_pdma0_pclk",
+	     "dout_misc_nocp",
+	     CLK_CON_GAT_GOUT_BLK_MISC_UID_QE_PDMA0_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_QE_RTIC_ACLK, "gout_misc_qe_rtic_aclk",
+	     "mout_misc_noc_user",
+	     CLK_CON_GAT_GOUT_BLK_MISC_UID_QE_RTIC_IPCLKPORT_ACLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_QE_RTIC_PCLK, "gout_misc_qe_rtic_pclk",
+	     "dout_misc_nocp",
+	     CLK_CON_GAT_GOUT_BLK_MISC_UID_QE_RTIC_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_QE_SC_ACLK, "gout_misc_qe_sc_aclk",
+	     "mout_misc_sc_user",
+	     CLK_CON_GAT_GOUT_BLK_MISC_UID_QE_SC_IPCLKPORT_ACLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_QE_SC_PCLK, "gout_misc_qe_sc_pclk",
+	     "dout_misc_nocp",
+	     CLK_CON_GAT_GOUT_BLK_MISC_UID_QE_SC_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_QE_SPDMA0_ACLK, "gout_misc_qe_spdma0_aclk",
+	     "mout_misc_noc_user",
+	     CLK_CON_GAT_GOUT_BLK_MISC_UID_QE_SPDMA0_IPCLKPORT_ACLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_QE_SPDMA0_PCLK, "gout_misc_qe_spdma0_pclk",
+	     "dout_misc_nocp",
+	     CLK_CON_GAT_GOUT_BLK_MISC_UID_QE_SPDMA0_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_CLK_MISC_GIC_CLK, "gout_misc_clk_misc_gic_clk",
+	     "dout_misc_gic",
+	     CLK_CON_GAT_GOUT_BLK_MISC_UID_RSTNSYNC_CLK_MISC_GIC_IPCLKPORT_CLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_CLK_MISC_NOCD_CLK, "gout_misc_clk_misc_nocd_clk",
+	     "mout_misc_noc_user",
+	     CLK_CON_GAT_GOUT_BLK_MISC_UID_RSTNSYNC_CLK_MISC_NOCD_IPCLKPORT_CLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_CLK_MISC_NOCP_CLK, "gout_misc_clk_misc_nocp_clk",
+	     "dout_misc_nocp",
+	     CLK_CON_GAT_GOUT_BLK_MISC_UID_RSTNSYNC_CLK_MISC_NOCP_IPCLKPORT_CLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_CLK_MISC_SC_CLK, "gout_misc_clk_misc_sc_clk",
+	     "mout_misc_sc_user",
+	     CLK_CON_GAT_GOUT_BLK_MISC_UID_RSTNSYNC_CLK_MISC_SC_IPCLKPORT_CLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_RTIC_I_ACLK, "gout_misc_rtic_i_aclk",
+	     "mout_misc_noc_user",
+	     CLK_CON_GAT_GOUT_BLK_MISC_UID_RTIC_IPCLKPORT_I_ACLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_RTIC_I_PCLK, "gout_misc_rtic_i_pclk",
+	     "dout_misc_nocp",
+	     CLK_CON_GAT_GOUT_BLK_MISC_UID_RTIC_IPCLKPORT_I_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_SC_I_PCLK, "gout_misc_sc_i_pclk", "dout_misc_nocp",
+	     CLK_CON_GAT_GOUT_BLK_MISC_UID_SC_IPCLKPORT_I_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_SPDMA0_ACLK, "gout_misc_spdma0_aclk",
+	     "mout_misc_noc_user",
+	     CLK_CON_GAT_GOUT_BLK_MISC_UID_SPDMA0_IPCLKPORT_ACLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_SSMT_DIT_ACLK, "gout_misc_ssmt_dit_aclk",
+	     "mout_misc_noc_user",
+	     CLK_CON_GAT_GOUT_BLK_MISC_UID_SSMT_DIT_IPCLKPORT_ACLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_SSMT_DIT_PCLK, "gout_misc_ssmt_dit_pclk",
+	     "dout_misc_nocp",
+	     CLK_CON_GAT_GOUT_BLK_MISC_UID_SSMT_DIT_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_SSMT_PDMA0_ACLK, "gout_misc_ssmt_pdma0_aclk",
+	     "mout_misc_noc_user",
+	     CLK_CON_GAT_GOUT_BLK_MISC_UID_SSMT_PDMA0_IPCLKPORT_ACLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_SSMT_PDMA0_PCLK, "gout_misc_ssmt_pdma0_pclk",
+	     "dout_misc_nocp",
+	     CLK_CON_GAT_GOUT_BLK_MISC_UID_SSMT_PDMA0_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_SSMT_RTIC_ACLK, "gout_misc_ssmt_rtic_aclk",
+	     "mout_misc_noc_user",
+	     CLK_CON_GAT_GOUT_BLK_MISC_UID_SSMT_RTIC_IPCLKPORT_ACLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_SSMT_RTIC_PCLK, "gout_misc_ssmt_rtic_pclk",
+	     "dout_misc_nocp",
+	     CLK_CON_GAT_GOUT_BLK_MISC_UID_SSMT_RTIC_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_SSMT_SC_ACLK, "gout_misc_ssmt_sc_aclk",
+	     "mout_misc_sc_user",
+	     CLK_CON_GAT_GOUT_BLK_MISC_UID_SSMT_SC_IPCLKPORT_ACLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_SSMT_SC_PCLK, "gout_misc_ssmt_sc_pclk",
+	     "dout_misc_nocp",
+	     CLK_CON_GAT_GOUT_BLK_MISC_UID_SSMT_SC_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_SSMT_SPDMA0_ACLK, "gout_misc_ssmt_spdma0_aclk",
+	     "mout_misc_noc_user",
+	     CLK_CON_GAT_GOUT_BLK_MISC_UID_SSMT_SPDMA0_IPCLKPORT_ACLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_SSMT_SPDMA0_PCLK, "gout_misc_ssmt_spdma0_pclk",
+	     "dout_misc_nocp",
+	     CLK_CON_GAT_GOUT_BLK_MISC_UID_SSMT_SPDMA0_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_SYSMMU_S0_PMMU0_MISC_CLK,
+	     "gout_misc_sysmmu_s0_pmmu0_misc_clk", "mout_misc_noc_user",
+	     CLK_CON_GAT_GOUT_BLK_MISC_UID_SYSMMU_S0_PMMU0_MISC_IPCLKPORT_CLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_SYSREG_MISC_PCLK, "gout_misc_sysreg_misc_pclk",
+	     "dout_misc_nocp",
+	     CLK_CON_GAT_GOUT_BLK_MISC_UID_SYSREG_MISC_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_TMU_SUB_PCLK, "gout_misc_tmu_sub_pclk",
+	     "dout_misc_nocp",
+	     CLK_CON_GAT_GOUT_BLK_MISC_UID_TMU_SUB_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_TMU_TOP_PCLK, "gout_misc_tmu_top_pclk",
+	     "dout_misc_nocp",
+	     CLK_CON_GAT_GOUT_BLK_MISC_UID_TMU_TOP_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_WDT_CLUSTER0_PCLK, "gout_misc_wdt_cluster0_pclk",
+	     "dout_misc_nocp",
+	     CLK_CON_GAT_GOUT_BLK_MISC_UID_WDT_CLUSTER0_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_WDT_CLUSTER1_PCLK, "gout_misc_wdt_cluster1_pclk",
+	     "dout_misc_nocp",
+	     CLK_CON_GAT_GOUT_BLK_MISC_UID_WDT_CLUSTER1_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_MISC_XIU_D0_MISC_ACLK, "gout_misc_xiu_d0_misc_aclk",
+	     "mout_misc_noc_user",
+	     CLK_CON_GAT_GOUT_BLK_MISC_UID_XIU_D0_MISC_IPCLKPORT_ACLK,
+	     21, 0, 0),
+};
+
+static const struct samsung_cmu_info misc_cmu_info __initconst = {
+	.mux_clks		= misc_mux_clks,
+	.nr_mux_clks		= ARRAY_SIZE(misc_mux_clks),
+	.div_clks		= misc_div_clks,
+	.nr_div_clks		= ARRAY_SIZE(misc_div_clks),
+	.gate_clks		= misc_gate_clks,
+	.nr_gate_clks		= ARRAY_SIZE(misc_gate_clks),
+	.nr_clk_ids		= CLKS_NR_MISC,
+	.clk_regs		= misc_clk_regs,
+	.nr_clk_regs		= ARRAY_SIZE(misc_clk_regs),
+	.sysreg_clk_regs	= drcg_memclk_sysreg,
+	.nr_sysreg_clk_regs	= ARRAY_SIZE(drcg_memclk_sysreg),
+	.clk_name		= "bus",
+	.auto_clock_gate	= true,
+	.gate_dbg_offset	= GS301_GATE_DBG_OFFSET,
+	.option_offset		= MISC_CMU_MISC_CONTROLLER_OPTION,
+	.drcg_offset		= GS301_DRCG_EN_OFFSET,
+	.memclk_offset		= GS301_MEMCLK_OFFSET,
+};
+
+static void __init gs301_cmu_misc_init(struct device_node *np)
+{
+	struct clk_hw *bus, *sss, *oscclk;
+
+	bus = gs301_register_input(np, MISC_BUS, "bus");
+	if (IS_ERR(bus))
+		return;
+
+	sss = gs301_register_input(np, MISC_SSS, "sss");
+	if (IS_ERR(sss))
+		goto unregister_bus;
+
+	oscclk = gs301_register_input(np, MISC_OSCCLK, "oscclk");
+	if (IS_ERR(oscclk))
+		goto unregister_sss;
+
+	exynos_arm64_register_cmu(NULL, np, &misc_cmu_info);
+	return;
+
+unregister_sss:
+	clk_hw_unregister_fixed_factor(sss);
+unregister_bus:
+	clk_hw_unregister_fixed_factor(bus);
+}
+
+CLK_OF_DECLARE(gs301_cmu_misc, "google,gs301-cmu-misc",
+	       gs301_cmu_misc_init);
-- 
2.98.0

