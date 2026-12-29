Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575827;
	b=QfN4kZeY9flvvwdamfQjt0N5IPujWlQmA3H3Hah2KxYlUYIPWq41PfMTubTdO16ni45C
	 4ie/ANsCvm7BehNo6k+RFFvfQrGcykPgs07wy7OOE8l880wQlWFC4jgryClLeNsY1tTif
	 hoJDRTGTP6jlv3JBe+lLAD+Vae4fzJYv6WmcitonPtoUkwmFXGg+uTLXZAO2SK5vioAB9
	 D93z87WdKnLSlEaCbV3lHspOA6/ZS4BSeqWKiqzi7+JQXInqJ7y74bjIq7ZFbj8YMQjTA
	 Z7HHGtofKgo+t5ebCo2Wxqj2hLhHbSCn14ZelK1MWTnB5Eds1ERzxjP5NnAq1XDSJHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575827;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GIQWwszAI7iGl57ZznUWummIe89s1BorVtvVe8ve0dk=;
	b=U4LlcAQ4zqrkLWZwm23LaBbS9F8EqPfkFFAZF55ZUhb0CiqinzUbHvufi/2fvQayIRS/
	 XJlCnr7poWHWSqrV2lJmGDezWQjrfl3tXppWgHrmDmP3NoaCB/VyRvxXkjomOKpwy8YHP
	 lOScI81SWAxTgo5VqyrB1YBwdSXQdRnwK4Z2kLqt8X8xXD4M+/tnW5fYz7Wp65AcfpHD+
	 PjLF/WITu3Gdzgwj6xxLxXtGSAcDm1GX7vTfwUPIu67B3JTTtMYvvt+knky+UQEPV1esh
	 P4RJoiLdf5sgalBGtD1Y5ztv29+AJR2Vl8aqwfoPzepZh342zfauj8stvkv8o7q8OBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Em55xpnz;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88DA7606A6AB
	for <linux-watchdog@vger.kernel.org>; Tue, 29 Dec 2026 20:23:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88DA7606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Em55xpnz
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-5607be82928so106629541cf.1
        for <linux-watchdog@vger.kernel.org>; Tue, 29 Dec 2026 12:23:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575824; x=1799180624; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GIQWwszAI7iGl57ZznUWummIe89s1BorVtvVe8ve0dk=;
        b=Em55xpnzGXNncBpzVceBMAibfEPGDWcXkXz0JGM+Li5ebC+YOMygDOLV1inxLzb6S7
         HGYrzauejp4qydWqSlTpbC80QmMtYAnQ9ekyVlP6AY4g5gBQ8IAKCXqE0B7a08wn06lZ
         arApTTtwUBburSo6W8V16yC/ru4xl440JblHqLIpigFo+w18lanuzWI+hEvzuajrcuzx
         uoiRI6iB5f3WeH3s2/O91ch3wN7LvlEdMpgxM1dpE2nsx4VVOKheOmOnZoO8BMMkx82U
         JxcQcZ4p4/rWyBo4cle+A/ZmuX9v/4hofOcRdMF/LAs174h3rxNf8X+N8kigPU0bNxh0
         6ntA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575824; x=1799180624;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GIQWwszAI7iGl57ZznUWummIe89s1BorVtvVe8ve0dk=;
        b=ve+rCTPovDwfBM1cBbm1HlhdA8G7IpbZ2eXmtIoMuiPXqq5j2EZHFNUB96rqU2MoRg
         yS8OeqBeNxHyW6+ItP3MX0QYh29kkAEjhLxD/HcqevLXkAYDytl3LZpCIJhnRGh1BYV7
         LDBXdLixSwCwpAuV7KaW0OBedaskjm0ixAs28Vwy2JxDFG0QbanSEO888AoGrwoorXml
         drLNqix09A30iLAZFoUanYYKJk3w+gX2/967kLB9IKTMqF32YwyNIWqsQ6z4cMyI2Wsa
         eOSwcmSeewEtsQfURfPb+hCjDM136xykixea6YVqB89OrbnKNlBxd/Afgo77Ka7dPicF
         KWbw==
X-Forwarded-Encrypted: i=1; AL+hErHjPIbrj+ZYDlKPFufC6xhaz5pBy2IatbZgTTld+IeLTOIj9wHn3cOM31x+mPDItP5w8tFfhL4kvVVeuPh9GQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEVz6GzB0rVAv+Pa112wkuChO1VDP+q1cepftfEajXC1EYwR4Kd
	HzCm+NlztrQgqYNfwDcrF2utVXp3FB518rdAY2J9+kLVXlzR+Iv1NOR7
X-Gm-Gg: AZFdTZdhnM+y02lEpHaH8ByEIZO9cgxTmQsddVukj9P152LAGLbhGQtqvNYJTjcYzDV
	S7oORh0+DL3GwhIkPL6EAyZVgTHBXeDH6LVkEsfXoru4p44iN9qSVT5b9VQ8sBIaKoukwkSPWyE
	BkFS3Z0NUmUofKg2bJqWTMJTrxoZnMhAPMp0+ZBFQaSknDvgnvf37usoczyEk/IOsvhd6wr3jMS
	4IHFqG/gGNiefMPEjenJHAO7K+y4z9EYsfTpVfRHHhbdSgHW9MsXST5sDBNHTgpuJ1pplQOB2Qu
	djy5LoYlFvHHaO1S45wg9rRDM6IWBEnZcgoznmzX3TLyKR8HwwoPzQnzIzPuKAAGfRRCK7p85N/
	mfWFxURfllt6qclaMUA39IfBTao5li7cMAnP57bGgEIMZAv7X0Pw+bzWEouXPsdLvDRfC8f5kNF
	0vlMiqnRoUzeJAV//s6w1pkOnPeJ6GIU91mTJIt8F+PUTr1xvuA6KiFgHUccYx9JOsKk16gag6d
	nd1403pn81LzsRQNK2nZ1gLBdTr4T97s6sjEuE2NMWmtA7dMiRI6CtOV2usKg6vV48fujsk7wm3
	N1ksXSu/kkS4iYqxR7Kfvom0UHB6UCaM6TxuZX8+iQ1lKWvxgTPaPIciwaJNhrjJueS8wnAs19M
	wqf1wk/vrDhkUz/NlkXoyBQI2VHGXddFarjJ2wgpgm08M/Xdhx4uMMkRCuruY
X-Received: by 2002:a05:622a:14ce:b0:55b:d100:efcf with SMTP id d75a77b69052e-5608f42f2dfmr416750611cf.9.1798575824294;
        Tue, 29 Dec 2026 12:23:44 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5607c73cae7sm230888251cf.20.2026.12.29.12.23.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:23:43 -0800 (PST)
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
Subject: [PATCH 07/12] clk: samsung: gs301: Add CMU_APM support
Date: Tue, 29 Dec 2026 15:19:50 -0500
Message-ID: <20261229201955.731569-8-trijalsaha2012@gmail.com>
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

Register the clocks of the APM block, which include those of its GPIO
controllers and mailboxes. APM is always powered, so register them during
clock init, before the drivers that use them. The rates of the PLL outputs
assume that the PLL runs at the same rate as on gs101, which has the same
oscillator: 24.576 MHz * 32 = 786.432 MHz.

Firmware already sets the global automatic mode in the controller option
register, so skip the initial write. Save and restore the muxes, dividers,
Q-channels, clock output and controller option in system sleep, like the
vendor's kernel does, and DRCG and MEMCLK in the SYSREG of the block. The
gates keep their settings.

Tested-by: Arjun Talekar <arjun22talekar@gmail.com> # Google Pixel 8, Tensor G3 (gs301)
Co-developed-by: Marcus Ramberg <marcus@means.no>
Signed-off-by: Marcus Ramberg <marcus@means.no>
Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 drivers/clk/samsung/clk-gs301.c | 727 ++++++++++++++++++++++++++++++++
 1 file changed, 727 insertions(+)

diff --git a/drivers/clk/samsung/clk-gs301.c b/drivers/clk/samsung/clk-gs301.c
index 18b20a055200..3ec44821d64c 100644
--- a/drivers/clk/samsung/clk-gs301.c
+++ b/drivers/clk/samsung/clk-gs301.c
@@ -17,10 +17,19 @@
 #include "clk-pll.h"
 
 #define CLKS_NR_TOP	(CLK_GOUT_CMU_TPU_TPUCTL + 1)
+#define CLKS_NR_APM	(CLK_APM_PLL_DIV16_APM + 1)
 
 #define GS301_GATE_DBG_OFFSET	0x4000
+#define GS301_DRCG_EN_OFFSET	0x0104
+#define GS301_MEMCLK_OFFSET	0x0108
 
 #define TOP_OSCCLK		"gs301_top_oscclk"
+#define APM_OSCCLK		"gs301_apm_oscclk"
+
+static const unsigned long drcg_memclk_sysreg[] __initconst = {
+	GS301_DRCG_EN_OFFSET,
+	GS301_MEMCLK_OFFSET,
+};
 
 /* Register offset definitions for CMU_TOP (0x26040000) */
 #define PLL_LOCKTIME_PLL_LF_MIF				0x0000
@@ -1399,3 +1408,721 @@ static void __init gs301_cmu_top_init(struct device_node *np)
 
 CLK_OF_DECLARE(gs301_cmu_top, "google,gs301-cmu-top",
 	       gs301_cmu_top_init);
+
+/* Register offset definitions for CMU_APM (0x15400000) */
+#define APM_CMU_APM_CONTROLLER_OPTION					0x0800
+#define CLKOUT_CON_BLK_APM_CMU_APM_CLKOUT0				0x0810
+#define CLK_CON_MUX_MUX_CLKCMU_APM_FUNC					0x1000
+#define CLK_CON_MUX_MUX_CLKCMU_APM_FUNCSRC				0x1004
+#define CLK_CON_DIV_DIV_CLK_APM_BOOST					0x1800
+#define CLK_CON_DIV_DIV_CLK_APM_I3C_PMIC				0x1804
+#define CLK_CON_DIV_DIV_CLK_APM_NOC					0x1808
+#define CLK_CON_DIV_DIV_CLK_APM_NOC_LH					0x180c
+#define CLK_CON_DIV_DIV_CLK_APM_USI0_UART				0x1810
+#define CLK_CON_DIV_DIV_CLK_APM_USI0_USI				0x1814
+#define CLK_CON_DIV_DIV_CLK_APM_USI1_UART				0x1818
+#define CLK_CON_GAT_CLK_BLK_APM_UID_APBIF_GPIO_CUSTOM_ALIVE_IPCLKPORT_PCLK	0x2000
+#define CLK_CON_GAT_CLK_BLK_APM_UID_APBIF_INTCOMB_VGPIO2APM_IPCLKPORT_PCLK	0x2004
+#define CLK_CON_GAT_CLK_BLK_APM_UID_APBIF_INTCOMB_VGPIO2AP_IPCLKPORT_PCLK	0x2008
+#define CLK_CON_GAT_CLK_BLK_APM_UID_APBIF_INTCOMB_VGPIO2PMU_IPCLKPORT_PCLK	0x200c
+#define CLK_CON_GAT_CLK_BLK_APM_UID_APM_CMU_APM_IPCLKPORT_PCLK		0x2010
+#define CLK_CON_GAT_CLK_BLK_APM_UID_APM_DMA_IPCLKPORT_PCLK		0x2014
+#define CLK_CON_GAT_CLK_BLK_APM_UID_APM_I3C_PMIC_IPCLKPORT_I_PCLK	0x2018
+#define CLK_CON_GAT_CLK_BLK_APM_UID_APM_I3C_PMIC_IPCLKPORT_I_SCLK	0x201c
+#define CLK_CON_GAT_CLK_BLK_APM_UID_D_TZPC_APM_CUSTOM_IPCLKPORT_PCLK	0x2020
+#define CLK_CON_GAT_CLK_BLK_APM_UID_GPC_APM_CUSTOM_IPCLKPORT_PCLK	0x2024
+#define CLK_CON_GAT_CLK_BLK_APM_UID_LH_AXI_MI_LG_SCAN2DRAM_CD_IPCLKPORT_I_CLK	0x2028
+#define CLK_CON_GAT_CLK_BLK_APM_UID_LH_AXI_MI_LP_ALIVE_CPUCL0_CD_IPCLKPORT_I_CLK	0x202c
+#define CLK_CON_GAT_CLK_BLK_APM_UID_LH_AXI_MI_LP_AOC_ALIVE_CU_IPCLKPORT_I_CLK	0x2030
+#define CLK_CON_GAT_CLK_BLK_APM_UID_LH_AXI_MI_P_ALIVE_CU_IPCLKPORT_I_CLK	0x2034
+#define CLK_CON_GAT_CLK_BLK_APM_UID_LH_AXI_SI_LG_SCAN2DRAM_CD_IPCLKPORT_I_CLK	0x2038
+#define CLK_CON_GAT_CLK_BLK_APM_UID_LH_AXI_SI_LP_ALIVE_CPUCL0_CD_IPCLKPORT_I_CLK	0x203c
+#define CLK_CON_GAT_CLK_BLK_APM_UID_LH_AXI_SI_LP_AOC_ALIVE_CU_IPCLKPORT_I_CLK	0x2040
+#define CLK_CON_GAT_CLK_BLK_APM_UID_LH_AXI_SI_P_ALIVE_CU_IPCLKPORT_I_CLK	0x2044
+#define CLK_CON_GAT_CLK_BLK_APM_UID_MAILBOX_AOC_AURCORE0_IPCLKPORT_PCLK	0x2048
+#define CLK_CON_GAT_CLK_BLK_APM_UID_MAILBOX_AOC_AURCORE1_IPCLKPORT_PCLK	0x204c
+#define CLK_CON_GAT_CLK_BLK_APM_UID_MAILBOX_AOC_AURCORE2_IPCLKPORT_PCLK	0x2050
+#define CLK_CON_GAT_CLK_BLK_APM_UID_MAILBOX_AOC_AURMCU_IPCLKPORT_PCLK	0x2054
+#define CLK_CON_GAT_CLK_BLK_APM_UID_MAILBOX_APM_AURMCU_IPCLKPORT_PCLK	0x2058
+#define CLK_CON_GAT_CLK_BLK_APM_UID_MAILBOX_APM_AUR_IPCLKPORT_PCLK	0x205c
+#define CLK_CON_GAT_CLK_BLK_APM_UID_MAILBOX_AP_AOCA32_IPCLKPORT_PCLK	0x2060
+#define CLK_CON_GAT_CLK_BLK_APM_UID_MAILBOX_AP_AOCF1_IPCLKPORT_PCLK	0x2064
+#define CLK_CON_GAT_CLK_BLK_APM_UID_MAILBOX_AP_AOCP6_IPCLKPORT_PCLK	0x2068
+#define CLK_CON_GAT_CLK_BLK_APM_UID_MAILBOX_AP_AURCORE0_IPCLKPORT_PCLK	0x206c
+#define CLK_CON_GAT_CLK_BLK_APM_UID_MAILBOX_AP_AURCORE1_IPCLKPORT_PCLK	0x2070
+#define CLK_CON_GAT_CLK_BLK_APM_UID_MAILBOX_AP_AURCORE2_IPCLKPORT_PCLK	0x2074
+#define CLK_CON_GAT_CLK_BLK_APM_UID_MAILBOX_AP_AURMCUNS0_IPCLKPORT_PCLK	0x2078
+#define CLK_CON_GAT_CLK_BLK_APM_UID_MAILBOX_AP_AURMCUNS1_IPCLKPORT_PCLK	0x207c
+#define CLK_CON_GAT_CLK_BLK_APM_UID_MAILBOX_AP_AURMCUNS2_IPCLKPORT_PCLK	0x2080
+#define CLK_CON_GAT_CLK_BLK_APM_UID_MAILBOX_AP_AURMCUNS3_IPCLKPORT_PCLK	0x2084
+#define CLK_CON_GAT_CLK_BLK_APM_UID_MAILBOX_AP_AURMCUNS4_IPCLKPORT_PCLK	0x2088
+#define CLK_CON_GAT_CLK_BLK_APM_UID_MAILBOX_AP_AURMCUTZ_IPCLKPORT_PCLK	0x208c
+#define CLK_CON_GAT_CLK_BLK_APM_UID_MAILBOX_TPU_AURMCU_IPCLKPORT_PCLK	0x2090
+#define CLK_CON_GAT_CLK_BLK_APM_UID_PMU_IPCLKPORT_ACLK			0x2094
+#define CLK_CON_GAT_CLK_BLK_APM_UID_RSTNSYNC_CLK_APM_GREBE_DBGCORE_IPCLKPORT_CLK	0x2098
+#define CLK_CON_GAT_CLK_BLK_APM_UID_RSTNSYNC_CLK_APM_GREBE_IPCLKPORT_CLK	0x209c
+#define CLK_CON_GAT_CLK_BLK_APM_UID_RSTNSYNC_CLK_APM_I3C_PMIC_IPCLKPORT_CLK	0x20a0
+#define CLK_CON_GAT_CLK_BLK_APM_UID_RSTNSYNC_SR_CLK_APM_NOC_IPCLKPORT_CLK	0x20a4
+#define CLK_CON_GAT_CLK_BLK_APM_UID_RSTNSYNC_SR_CLK_APM_NOC_LH_IPCLKPORT_CLK	0x20a8
+#define CLK_CON_GAT_CLK_BLK_APM_UID_SLH_AXI_MI_LP_AOC_ALIVE_IPCLKPORT_I_CLK	0x20ac
+#define CLK_CON_GAT_CLK_BLK_APM_UID_SLH_AXI_MI_P_ALIVE_IPCLKPORT_I_CLK	0x20b0
+#define CLK_CON_GAT_CLK_BLK_APM_UID_SLH_AXI_SI_LG_SCAN2DRAM_IPCLKPORT_I_CLK	0x20b4
+#define CLK_CON_GAT_CLK_BLK_APM_UID_SLH_AXI_SI_LP_ALIVE_CPUCL0_IPCLKPORT_I_CLK	0x20b8
+#define CLK_CON_GAT_CLK_BLK_APM_UID_SYSMMU_S0_ALIVE_IPCLKPORT_CLK	0x20bc
+#define CLK_CON_GAT_CLK_BLK_APM_UID_SYSREG_APM_CUSTOM_IPCLKPORT_PCLK	0x20c0
+#define CLK_CON_GAT_CLK_BLK_APM_UID_XIU_D_ALIVE_IPCLKPORT_ACLK		0x20c4
+#define CLK_CON_GAT_CLK_CMU_BOOST_OPTION1				0x20c8
+#define CLK_CON_GAT_CLK_NOCL0_BOOST_OPTION1				0x20cc
+#define CLK_CON_GAT_CLK_NOCL1B_BOOST_OPTION1				0x20d0
+#define CLK_CON_GAT_GATE_CLKCMU_APM_FUNC				0x20d4
+#define CLK_CON_GAT_GOUT_BLK_APM_UID_APBIF_GPIO_ALIVE_IPCLKPORT_PCLK	0x20d8
+#define CLK_CON_GAT_GOUT_BLK_APM_UID_APBIF_GPIO_FAR_ALIVE_IPCLKPORT_PCLK	0x20dc
+#define CLK_CON_GAT_GOUT_BLK_APM_UID_APBIF_PMU_ALIVE_IPCLKPORT_PCLK	0x20e0
+#define CLK_CON_GAT_GOUT_BLK_APM_UID_APM_USI0_UART_IPCLKPORT_IPCLK	0x20e4
+#define CLK_CON_GAT_GOUT_BLK_APM_UID_APM_USI0_UART_IPCLKPORT_PCLK	0x20e8
+#define CLK_CON_GAT_GOUT_BLK_APM_UID_APM_USI0_USI_IPCLKPORT_IPCLK	0x20ec
+#define CLK_CON_GAT_GOUT_BLK_APM_UID_APM_USI0_USI_IPCLKPORT_PCLK	0x20f0
+#define CLK_CON_GAT_GOUT_BLK_APM_UID_APM_USI1_UART_INT_IPCLKPORT_IPCLK	0x20f4
+#define CLK_CON_GAT_GOUT_BLK_APM_UID_APM_USI1_UART_INT_IPCLKPORT_PCLK	0x20f8
+#define CLK_CON_GAT_GOUT_BLK_APM_UID_D_TZPC_APM_IPCLKPORT_PCLK		0x20fc
+#define CLK_CON_GAT_GOUT_BLK_APM_UID_GPC_APM_IPCLKPORT_PCLK		0x2100
+#define CLK_CON_GAT_GOUT_BLK_APM_UID_GREBEINTEGRATION_IPCLKPORT_HCLK	0x2104
+#define CLK_CON_GAT_GOUT_BLK_APM_UID_INTMEM_IPCLKPORT_ACLK		0x2108
+#define CLK_CON_GAT_GOUT_BLK_APM_UID_INTMEM_IPCLKPORT_PCLK		0x210c
+#define CLK_CON_GAT_GOUT_BLK_APM_UID_LH_AXI_MI_IG_SWD_IPCLKPORT_I_CLK	0x2110
+#define CLK_CON_GAT_GOUT_BLK_APM_UID_LH_AXI_SI_D_ALIVE_IPCLKPORT_I_CLK	0x2114
+#define CLK_CON_GAT_GOUT_BLK_APM_UID_MAILBOX_APM_AOC_IPCLKPORT_PCLK	0x2118
+#define CLK_CON_GAT_GOUT_BLK_APM_UID_MAILBOX_APM_AP_IPCLKPORT_PCLK	0x211c
+#define CLK_CON_GAT_GOUT_BLK_APM_UID_MAILBOX_APM_GSA_IPCLKPORT_PCLK	0x2120
+#define CLK_CON_GAT_GOUT_BLK_APM_UID_MAILBOX_APM_SWD_IPCLKPORT_PCLK	0x2124
+#define CLK_CON_GAT_GOUT_BLK_APM_UID_MAILBOX_APM_TPU_IPCLKPORT_PCLK	0x2128
+#define CLK_CON_GAT_GOUT_BLK_APM_UID_MAILBOX_AP_DBGCORE_IPCLKPORT_PCLK	0x212c
+#define CLK_CON_GAT_GOUT_BLK_APM_UID_PMU_INTR_GEN_IPCLKPORT_PCLK	0x2130
+#define CLK_CON_GAT_GOUT_BLK_APM_UID_ROM_CRC32_HOST_IPCLKPORT_ACLK	0x2134
+#define CLK_CON_GAT_GOUT_BLK_APM_UID_ROM_CRC32_HOST_IPCLKPORT_PCLK	0x2138
+#define CLK_CON_GAT_GOUT_BLK_APM_UID_RSTNSYNC_CLK_APM_NOC_IPCLKPORT_CLK	0x213c
+#define CLK_CON_GAT_GOUT_BLK_APM_UID_RSTNSYNC_SR_CLK_APM_USI0_UART_IPCLKPORT_CLK	0x2140
+#define CLK_CON_GAT_GOUT_BLK_APM_UID_RSTNSYNC_SR_CLK_APM_USI0_USI_IPCLKPORT_CLK	0x2144
+#define CLK_CON_GAT_GOUT_BLK_APM_UID_RSTNSYNC_SR_CLK_APM_USI1_UART_INT_IPCLKPORT_CLK	0x2148
+#define CLK_CON_GAT_GOUT_BLK_APM_UID_RTC_IPCLKPORT_PCLK			0x214c
+#define CLK_CON_GAT_GOUT_BLK_APM_UID_SSMT_D_ALIVE_IPCLKPORT_ACLK	0x2150
+#define CLK_CON_GAT_GOUT_BLK_APM_UID_SSMT_D_ALIVE_IPCLKPORT_PCLK	0x2154
+#define CLK_CON_GAT_GOUT_BLK_APM_UID_SSMT_LP_ALIVE_CPUCL0_IPCLKPORT_ACLK	0x2158
+#define CLK_CON_GAT_GOUT_BLK_APM_UID_SSMT_LP_ALIVE_CPUCL0_IPCLKPORT_PCLK	0x215c
+#define CLK_CON_GAT_GOUT_BLK_APM_UID_SS_DBGCORE_IPCLKPORT_SS_DBGCORE_IPCLKPORT_HCLK	0x2160
+#define CLK_CON_GAT_GOUT_BLK_APM_UID_SYSMMU_S0_PMMU0_ALIVE_IPCLKPORT_CLK	0x2164
+#define CLK_CON_GAT_GOUT_BLK_APM_UID_SYSREG_APM_IPCLKPORT_PCLK		0x2168
+#define CLK_CON_GAT_GOUT_BLK_APM_UID_TRTC_IPCLKPORT_PCLK		0x216c
+#define CLK_CON_GAT_GOUT_BLK_APM_UID_WDT_APM_IPCLKPORT_PCLK		0x2170
+#define CLK_CON_GAT_GOUT_BLK_APM_UID_XIU_DP_ALIVE_IPCLKPORT_ACLK	0x2174
+#define DMYQCH_CON_APM_I3C_PMIC_QCH_S					0x3000
+#define QCH_CON_APBIF_GPIO_ALIVE_QCH					0x303c
+#define QCH_CON_APBIF_GPIO_CUSTOM_ALIVE_QCH				0x3040
+#define QCH_CON_APBIF_GPIO_FAR_ALIVE_QCH				0x3044
+#define QCH_CON_APBIF_INTCOMB_VGPIO2APM_QCH				0x3048
+#define QCH_CON_APBIF_INTCOMB_VGPIO2AP_QCH				0x304c
+#define QCH_CON_APBIF_INTCOMB_VGPIO2PMU_QCH				0x3050
+#define QCH_CON_APBIF_PMU_ALIVE_QCH					0x3054
+#define QCH_CON_APM_CMU_APM_QCH						0x3058
+#define QCH_CON_APM_DMA_QCH						0x305c
+#define QCH_CON_APM_I3C_PMIC_QCH_P					0x3060
+#define QCH_CON_APM_USI0_UART_QCH					0x3064
+#define QCH_CON_APM_USI0_USI_QCH					0x3068
+#define QCH_CON_APM_USI1_UART_INT_QCH					0x306c
+#define QCH_CON_D_TZPC_APM_CUSTOM_QCH					0x3070
+#define QCH_CON_D_TZPC_APM_QCH						0x3074
+#define QCH_CON_GPC_APM_CUSTOM_QCH					0x3078
+#define QCH_CON_GPC_APM_QCH						0x307c
+#define QCH_CON_GREBEINTEGRATION_QCH_DBG				0x3080
+#define QCH_CON_GREBEINTEGRATION_QCH_GREBE				0x3084
+#define QCH_CON_INTMEM_QCH						0x3088
+#define QCH_CON_LH_AXI_MI_IG_SWD_QCH					0x308c
+#define QCH_CON_LH_AXI_MI_LG_SCAN2DRAM_CD_QCH				0x3090
+#define QCH_CON_LH_AXI_MI_LP_ALIVE_CPUCL0_CD_QCH			0x3094
+#define QCH_CON_LH_AXI_MI_LP_AOC_ALIVE_CU_QCH				0x3098
+#define QCH_CON_LH_AXI_MI_P_ALIVE_CU_QCH				0x309c
+#define QCH_CON_LH_AXI_SI_D_ALIVE_QCH					0x30a0
+#define QCH_CON_LH_AXI_SI_LG_SCAN2DRAM_CD_QCH				0x30a4
+#define QCH_CON_LH_AXI_SI_LP_ALIVE_CPUCL0_CD_QCH			0x30a8
+#define QCH_CON_LH_AXI_SI_LP_AOC_ALIVE_CU_QCH				0x30ac
+#define QCH_CON_LH_AXI_SI_P_ALIVE_CU_QCH				0x30b0
+#define QCH_CON_MAILBOX_AOC_AURCORE0_QCH				0x30b4
+#define QCH_CON_MAILBOX_AOC_AURCORE1_QCH				0x30b8
+#define QCH_CON_MAILBOX_AOC_AURCORE2_QCH				0x30bc
+#define QCH_CON_MAILBOX_AOC_AURMCU_QCH					0x30c0
+#define QCH_CON_MAILBOX_APM_AOC_QCH					0x30c4
+#define QCH_CON_MAILBOX_APM_AP_QCH					0x30c8
+#define QCH_CON_MAILBOX_APM_AURMCU_QCH					0x30cc
+#define QCH_CON_MAILBOX_APM_AUR_QCH					0x30d0
+#define QCH_CON_MAILBOX_APM_GSA_QCH					0x30d4
+#define QCH_CON_MAILBOX_APM_SWD_QCH					0x30d8
+#define QCH_CON_MAILBOX_APM_TPU_QCH					0x30dc
+#define QCH_CON_MAILBOX_AP_AOCA32_QCH					0x30e0
+#define QCH_CON_MAILBOX_AP_AOCF1_QCH					0x30e4
+#define QCH_CON_MAILBOX_AP_AOCP6_QCH					0x30e8
+#define QCH_CON_MAILBOX_AP_AURCORE0_QCH					0x30ec
+#define QCH_CON_MAILBOX_AP_AURCORE1_QCH					0x30f0
+#define QCH_CON_MAILBOX_AP_AURCORE2_QCH					0x30f4
+#define QCH_CON_MAILBOX_AP_AURMCUNS0_QCH				0x30f8
+#define QCH_CON_MAILBOX_AP_AURMCUNS1_QCH				0x30fc
+#define QCH_CON_MAILBOX_AP_AURMCUNS2_QCH				0x3100
+#define QCH_CON_MAILBOX_AP_AURMCUNS3_QCH				0x3104
+#define QCH_CON_MAILBOX_AP_AURMCUNS4_QCH				0x3108
+#define QCH_CON_MAILBOX_AP_AURMCUTZ_QCH					0x310c
+#define QCH_CON_MAILBOX_AP_DBGCORE_QCH					0x3110
+#define QCH_CON_MAILBOX_TPU_AURMCU_QCH					0x3114
+#define QCH_CON_PMU_INTR_GEN_QCH					0x3118
+#define QCH_CON_PMU_QCH							0x311c
+#define QCH_CON_ROM_CRC32_HOST_QCH					0x3120
+#define QCH_CON_RSTNSYNC_CLK_APM_GREBE_DBGCORE_QCH			0x3124
+#define QCH_CON_RSTNSYNC_CLK_APM_GREBE_QCH				0x3128
+#define QCH_CON_RTC_QCH							0x312c
+#define QCH_CON_SLH_AXI_MI_LP_AOC_ALIVE_QCH				0x3130
+#define QCH_CON_SLH_AXI_MI_P_ALIVE_QCH					0x3134
+#define QCH_CON_SLH_AXI_SI_LG_SCAN2DRAM_QCH				0x3138
+#define QCH_CON_SLH_AXI_SI_LP_ALIVE_CPUCL0_QCH				0x313c
+#define QCH_CON_SSMT_D_ALIVE_QCH					0x3140
+#define QCH_CON_SSMT_LP_ALIVE_CPUCL0_QCH				0x3144
+#define QCH_CON_SS_DBGCORE_QCH_DBG					0x3148
+#define QCH_CON_SS_DBGCORE_QCH_GREBE					0x314c
+#define QCH_CON_SYSMMU_S0_ALIVE_QCH					0x3150
+#define QCH_CON_SYSMMU_S0_PMMU0_ALIVE_QCH				0x3154
+#define QCH_CON_SYSREG_APM_CUSTOM_QCH					0x3158
+#define QCH_CON_SYSREG_APM_QCH						0x315c
+#define QCH_CON_TRTC_QCH						0x3160
+#define QCH_CON_WDT_APM_QCH						0x3180
+
+static const unsigned long apm_clk_regs[] __initconst = {
+	CLK_CON_DIV_DIV_CLK_APM_BOOST,
+	CLK_CON_DIV_DIV_CLK_APM_I3C_PMIC,
+	CLK_CON_DIV_DIV_CLK_APM_NOC,
+	CLK_CON_DIV_DIV_CLK_APM_NOC_LH,
+	CLK_CON_DIV_DIV_CLK_APM_USI0_UART,
+	CLK_CON_DIV_DIV_CLK_APM_USI0_USI,
+	CLK_CON_DIV_DIV_CLK_APM_USI1_UART,
+	CLK_CON_MUX_MUX_CLKCMU_APM_FUNC,
+	CLK_CON_MUX_MUX_CLKCMU_APM_FUNCSRC,
+	DMYQCH_CON_APM_I3C_PMIC_QCH_S,
+	QCH_CON_APBIF_GPIO_ALIVE_QCH,
+	QCH_CON_APBIF_GPIO_CUSTOM_ALIVE_QCH,
+	QCH_CON_APBIF_GPIO_FAR_ALIVE_QCH,
+	QCH_CON_APBIF_INTCOMB_VGPIO2APM_QCH,
+	QCH_CON_APBIF_INTCOMB_VGPIO2AP_QCH,
+	QCH_CON_APBIF_INTCOMB_VGPIO2PMU_QCH,
+	QCH_CON_APBIF_PMU_ALIVE_QCH,
+	QCH_CON_APM_CMU_APM_QCH,
+	QCH_CON_APM_DMA_QCH,
+	QCH_CON_APM_I3C_PMIC_QCH_P,
+	QCH_CON_APM_USI0_UART_QCH,
+	QCH_CON_APM_USI0_USI_QCH,
+	QCH_CON_APM_USI1_UART_INT_QCH,
+	QCH_CON_D_TZPC_APM_CUSTOM_QCH,
+	QCH_CON_D_TZPC_APM_QCH,
+	QCH_CON_GPC_APM_CUSTOM_QCH,
+	QCH_CON_GPC_APM_QCH,
+	QCH_CON_GREBEINTEGRATION_QCH_DBG,
+	QCH_CON_GREBEINTEGRATION_QCH_GREBE,
+	QCH_CON_INTMEM_QCH,
+	QCH_CON_LH_AXI_MI_IG_SWD_QCH,
+	QCH_CON_LH_AXI_MI_LG_SCAN2DRAM_CD_QCH,
+	QCH_CON_LH_AXI_MI_LP_ALIVE_CPUCL0_CD_QCH,
+	QCH_CON_LH_AXI_MI_LP_AOC_ALIVE_CU_QCH,
+	QCH_CON_LH_AXI_MI_P_ALIVE_CU_QCH,
+	QCH_CON_LH_AXI_SI_D_ALIVE_QCH,
+	QCH_CON_LH_AXI_SI_LG_SCAN2DRAM_CD_QCH,
+	QCH_CON_LH_AXI_SI_LP_ALIVE_CPUCL0_CD_QCH,
+	QCH_CON_LH_AXI_SI_LP_AOC_ALIVE_CU_QCH,
+	QCH_CON_LH_AXI_SI_P_ALIVE_CU_QCH,
+	QCH_CON_MAILBOX_AOC_AURCORE0_QCH,
+	QCH_CON_MAILBOX_AOC_AURCORE1_QCH,
+	QCH_CON_MAILBOX_AOC_AURCORE2_QCH,
+	QCH_CON_MAILBOX_AOC_AURMCU_QCH,
+	QCH_CON_MAILBOX_APM_AOC_QCH,
+	QCH_CON_MAILBOX_APM_AP_QCH,
+	QCH_CON_MAILBOX_APM_AURMCU_QCH,
+	QCH_CON_MAILBOX_APM_AUR_QCH,
+	QCH_CON_MAILBOX_APM_GSA_QCH,
+	QCH_CON_MAILBOX_APM_SWD_QCH,
+	QCH_CON_MAILBOX_APM_TPU_QCH,
+	QCH_CON_MAILBOX_AP_AOCA32_QCH,
+	QCH_CON_MAILBOX_AP_AOCF1_QCH,
+	QCH_CON_MAILBOX_AP_AOCP6_QCH,
+	QCH_CON_MAILBOX_AP_AURCORE0_QCH,
+	QCH_CON_MAILBOX_AP_AURCORE1_QCH,
+	QCH_CON_MAILBOX_AP_AURCORE2_QCH,
+	QCH_CON_MAILBOX_AP_AURMCUNS0_QCH,
+	QCH_CON_MAILBOX_AP_AURMCUNS1_QCH,
+	QCH_CON_MAILBOX_AP_AURMCUNS2_QCH,
+	QCH_CON_MAILBOX_AP_AURMCUNS3_QCH,
+	QCH_CON_MAILBOX_AP_AURMCUNS4_QCH,
+	QCH_CON_MAILBOX_AP_AURMCUTZ_QCH,
+	QCH_CON_MAILBOX_AP_DBGCORE_QCH,
+	QCH_CON_MAILBOX_TPU_AURMCU_QCH,
+	QCH_CON_PMU_INTR_GEN_QCH,
+	QCH_CON_PMU_QCH,
+	QCH_CON_ROM_CRC32_HOST_QCH,
+	QCH_CON_RSTNSYNC_CLK_APM_GREBE_DBGCORE_QCH,
+	QCH_CON_RSTNSYNC_CLK_APM_GREBE_QCH,
+	QCH_CON_RTC_QCH,
+	QCH_CON_SLH_AXI_MI_LP_AOC_ALIVE_QCH,
+	QCH_CON_SLH_AXI_MI_P_ALIVE_QCH,
+	QCH_CON_SLH_AXI_SI_LG_SCAN2DRAM_QCH,
+	QCH_CON_SLH_AXI_SI_LP_ALIVE_CPUCL0_QCH,
+	QCH_CON_SSMT_D_ALIVE_QCH,
+	QCH_CON_SSMT_LP_ALIVE_CPUCL0_QCH,
+	QCH_CON_SS_DBGCORE_QCH_DBG,
+	QCH_CON_SS_DBGCORE_QCH_GREBE,
+	QCH_CON_SYSMMU_S0_ALIVE_QCH,
+	QCH_CON_SYSMMU_S0_PMMU0_ALIVE_QCH,
+	QCH_CON_SYSREG_APM_CUSTOM_QCH,
+	QCH_CON_SYSREG_APM_QCH,
+	QCH_CON_TRTC_QCH,
+	QCH_CON_WDT_APM_QCH,
+	CLKOUT_CON_BLK_APM_CMU_APM_CLKOUT0,
+	APM_CMU_APM_CONTROLLER_OPTION,
+};
+
+PNAME(mout_apm_func_p)			= { APM_OSCCLK,
+					    "mout_apm_funcsrc",
+					    "pad_clk_apm",
+					    APM_OSCCLK };
+PNAME(mout_apm_funcsrc_p)		= { "pll_alv_div2_apm",
+					    "pll_alv_div4_apm",
+					    "pll_alv_div16_apm",
+					    "pll_alv_div8_apm" };
+
+static const struct samsung_fixed_rate_clock apm_fixed_clks[] __initconst = {
+	FRATE(CLK_APM_PLL_DIV2_APM, "pll_alv_div2_apm", NULL, 0, 393216000),
+	FRATE(CLK_APM_PLL_DIV4_APM, "pll_alv_div4_apm", NULL, 0, 196608000),
+	FRATE(CLK_APM_PLL_DIV8_APM, "pll_alv_div8_apm", NULL, 0, 98304000),
+	FRATE(CLK_APM_PLL_DIV16_APM, "pll_alv_div16_apm", NULL, 0, 49152000),
+	FRATE(0, "pad_clk_apm", NULL, 0, 100000000),
+};
+
+static const struct samsung_mux_clock apm_mux_clks[] __initconst = {
+	MUX(CLK_MOUT_APM_FUNC, "mout_apm_func", mout_apm_func_p,
+	    CLK_CON_MUX_MUX_CLKCMU_APM_FUNC, 0, 2),
+	MUX(CLK_MOUT_APM_FUNCSRC, "mout_apm_funcsrc", mout_apm_funcsrc_p,
+	    CLK_CON_MUX_MUX_CLKCMU_APM_FUNCSRC, 0, 2),
+};
+
+static const struct samsung_div_clock apm_div_clks[] __initconst = {
+	DIV(CLK_DOUT_APM_BOOST, "dout_apm_boost", "gout_apm_func",
+	    CLK_CON_DIV_DIV_CLK_APM_BOOST, 0, 2),
+	DIV(CLK_DOUT_APM_I3C_PMIC, "dout_apm_i3c_pmic", "gout_apm_func",
+	    CLK_CON_DIV_DIV_CLK_APM_I3C_PMIC, 0, 4),
+	DIV(CLK_DOUT_APM_NOC, "dout_apm_noc", "gout_apm_func",
+	    CLK_CON_DIV_DIV_CLK_APM_NOC, 0, 3),
+	DIV(CLK_DOUT_APM_NOC_LH, "dout_apm_noc_lh", "dout_apm_noc",
+	    CLK_CON_DIV_DIV_CLK_APM_NOC_LH, 0, 3),
+	DIV(CLK_DOUT_APM_USI0_UART, "dout_apm_usi0_uart", "gout_apm_func",
+	    CLK_CON_DIV_DIV_CLK_APM_USI0_UART, 0, 7),
+	DIV(CLK_DOUT_APM_USI0_USI, "dout_apm_usi0_usi", "gout_apm_func",
+	    CLK_CON_DIV_DIV_CLK_APM_USI0_USI, 0, 7),
+	DIV(CLK_DOUT_APM_USI1_UART, "dout_apm_usi1_uart", "gout_apm_func",
+	    CLK_CON_DIV_DIV_CLK_APM_USI1_UART, 0, 7),
+};
+
+static const struct samsung_gate_clock apm_gate_clks[] __initconst = {
+	GATE(CLK_GOUT_APM_APBIF_GPIO_CUSTOM_ALIVE_PCLK,
+	     "gout_apm_apbif_gpio_custom_alive_pclk", "dout_apm_noc",
+	     CLK_CON_GAT_CLK_BLK_APM_UID_APBIF_GPIO_CUSTOM_ALIVE_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_APBIF_INTCOMB_VGPIO2APM_PCLK,
+	     "gout_apm_apbif_intcomb_vgpio2apm_pclk", "dout_apm_noc",
+	     CLK_CON_GAT_CLK_BLK_APM_UID_APBIF_INTCOMB_VGPIO2APM_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_APBIF_INTCOMB_VGPIO2AP_PCLK,
+	     "gout_apm_apbif_intcomb_vgpio2ap_pclk", "dout_apm_noc",
+	     CLK_CON_GAT_CLK_BLK_APM_UID_APBIF_INTCOMB_VGPIO2AP_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_APBIF_INTCOMB_VGPIO2PMU_PCLK,
+	     "gout_apm_apbif_intcomb_vgpio2pmu_pclk", "dout_apm_noc",
+	     CLK_CON_GAT_CLK_BLK_APM_UID_APBIF_INTCOMB_VGPIO2PMU_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_APM_CMU_APM_PCLK, "gout_apm_apm_cmu_apm_pclk",
+	     "dout_apm_noc",
+	     CLK_CON_GAT_CLK_BLK_APM_UID_APM_CMU_APM_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_APM_DMA_PCLK, "gout_apm_apm_dma_pclk",
+	     "dout_apm_noc",
+	     CLK_CON_GAT_CLK_BLK_APM_UID_APM_DMA_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_APM_I3C_PMIC_I_PCLK, "gout_apm_apm_i3c_pmic_i_pclk",
+	     "dout_apm_noc",
+	     CLK_CON_GAT_CLK_BLK_APM_UID_APM_I3C_PMIC_IPCLKPORT_I_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_APM_I3C_PMIC_I_SCLK, "gout_apm_apm_i3c_pmic_i_sclk",
+	     "dout_apm_i3c_pmic",
+	     CLK_CON_GAT_CLK_BLK_APM_UID_APM_I3C_PMIC_IPCLKPORT_I_SCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_D_TZPC_APM_CUSTOM_PCLK,
+	     "gout_apm_d_tzpc_apm_custom_pclk", "dout_apm_noc",
+	     CLK_CON_GAT_CLK_BLK_APM_UID_D_TZPC_APM_CUSTOM_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_GPC_APM_CUSTOM_PCLK, "gout_apm_gpc_apm_custom_pclk",
+	     "dout_apm_noc",
+	     CLK_CON_GAT_CLK_BLK_APM_UID_GPC_APM_CUSTOM_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_LH_AXI_MI_LG_SCAN2DRAM_CD_I_CLK,
+	     "gout_apm_lh_axi_mi_lg_scan2dram_cd_i_clk", "dout_apm_noc_lh",
+	     CLK_CON_GAT_CLK_BLK_APM_UID_LH_AXI_MI_LG_SCAN2DRAM_CD_IPCLKPORT_I_CLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_LH_AXI_MI_LP_ALIVE_CPUCL0_CD_I_CLK,
+	     "gout_apm_lh_axi_mi_lp_alive_cpucl0_cd_i_clk", "dout_apm_noc_lh",
+	     CLK_CON_GAT_CLK_BLK_APM_UID_LH_AXI_MI_LP_ALIVE_CPUCL0_CD_IPCLKPORT_I_CLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_LH_AXI_MI_LP_AOC_ALIVE_CU_I_CLK,
+	     "gout_apm_lh_axi_mi_lp_aoc_alive_cu_i_clk", "dout_apm_noc",
+	     CLK_CON_GAT_CLK_BLK_APM_UID_LH_AXI_MI_LP_AOC_ALIVE_CU_IPCLKPORT_I_CLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_LH_AXI_MI_P_ALIVE_CU_I_CLK,
+	     "gout_apm_lh_axi_mi_p_alive_cu_i_clk", "dout_apm_noc",
+	     CLK_CON_GAT_CLK_BLK_APM_UID_LH_AXI_MI_P_ALIVE_CU_IPCLKPORT_I_CLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_LH_AXI_SI_LG_SCAN2DRAM_CD_I_CLK,
+	     "gout_apm_lh_axi_si_lg_scan2dram_cd_i_clk", "dout_apm_noc",
+	     CLK_CON_GAT_CLK_BLK_APM_UID_LH_AXI_SI_LG_SCAN2DRAM_CD_IPCLKPORT_I_CLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_LH_AXI_SI_LP_ALIVE_CPUCL0_CD_I_CLK,
+	     "gout_apm_lh_axi_si_lp_alive_cpucl0_cd_i_clk", "dout_apm_noc",
+	     CLK_CON_GAT_CLK_BLK_APM_UID_LH_AXI_SI_LP_ALIVE_CPUCL0_CD_IPCLKPORT_I_CLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_LH_AXI_SI_LP_AOC_ALIVE_CU_I_CLK,
+	     "gout_apm_lh_axi_si_lp_aoc_alive_cu_i_clk", "dout_apm_noc_lh",
+	     CLK_CON_GAT_CLK_BLK_APM_UID_LH_AXI_SI_LP_AOC_ALIVE_CU_IPCLKPORT_I_CLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_LH_AXI_SI_P_ALIVE_CU_I_CLK,
+	     "gout_apm_lh_axi_si_p_alive_cu_i_clk", "dout_apm_noc_lh",
+	     CLK_CON_GAT_CLK_BLK_APM_UID_LH_AXI_SI_P_ALIVE_CU_IPCLKPORT_I_CLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_MAILBOX_AOC_AURCORE0_PCLK,
+	     "gout_apm_mailbox_aoc_aurcore0_pclk", "dout_apm_noc",
+	     CLK_CON_GAT_CLK_BLK_APM_UID_MAILBOX_AOC_AURCORE0_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_MAILBOX_AOC_AURCORE1_PCLK,
+	     "gout_apm_mailbox_aoc_aurcore1_pclk", "dout_apm_noc",
+	     CLK_CON_GAT_CLK_BLK_APM_UID_MAILBOX_AOC_AURCORE1_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_MAILBOX_AOC_AURCORE2_PCLK,
+	     "gout_apm_mailbox_aoc_aurcore2_pclk", "dout_apm_noc",
+	     CLK_CON_GAT_CLK_BLK_APM_UID_MAILBOX_AOC_AURCORE2_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_MAILBOX_AOC_AURMCU_PCLK,
+	     "gout_apm_mailbox_aoc_aurmcu_pclk", "dout_apm_noc",
+	     CLK_CON_GAT_CLK_BLK_APM_UID_MAILBOX_AOC_AURMCU_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_MAILBOX_APM_AURMCU_PCLK,
+	     "gout_apm_mailbox_apm_aurmcu_pclk", "dout_apm_noc",
+	     CLK_CON_GAT_CLK_BLK_APM_UID_MAILBOX_APM_AURMCU_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_MAILBOX_APM_AUR_PCLK, "gout_apm_mailbox_apm_aur_pclk",
+	     "dout_apm_noc",
+	     CLK_CON_GAT_CLK_BLK_APM_UID_MAILBOX_APM_AUR_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_MAILBOX_AP_AOCA32_PCLK,
+	     "gout_apm_mailbox_ap_aoca32_pclk", "dout_apm_noc",
+	     CLK_CON_GAT_CLK_BLK_APM_UID_MAILBOX_AP_AOCA32_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_MAILBOX_AP_AOCF1_PCLK,
+	     "gout_apm_mailbox_ap_aocf1_pclk", "dout_apm_noc",
+	     CLK_CON_GAT_CLK_BLK_APM_UID_MAILBOX_AP_AOCF1_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_MAILBOX_AP_AOCP6_PCLK,
+	     "gout_apm_mailbox_ap_aocp6_pclk", "dout_apm_noc",
+	     CLK_CON_GAT_CLK_BLK_APM_UID_MAILBOX_AP_AOCP6_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_MAILBOX_AP_AURCORE0_PCLK,
+	     "gout_apm_mailbox_ap_aurcore0_pclk", "dout_apm_noc",
+	     CLK_CON_GAT_CLK_BLK_APM_UID_MAILBOX_AP_AURCORE0_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_MAILBOX_AP_AURCORE1_PCLK,
+	     "gout_apm_mailbox_ap_aurcore1_pclk", "dout_apm_noc",
+	     CLK_CON_GAT_CLK_BLK_APM_UID_MAILBOX_AP_AURCORE1_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_MAILBOX_AP_AURCORE2_PCLK,
+	     "gout_apm_mailbox_ap_aurcore2_pclk", "dout_apm_noc",
+	     CLK_CON_GAT_CLK_BLK_APM_UID_MAILBOX_AP_AURCORE2_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_MAILBOX_AP_AURMCUNS0_PCLK,
+	     "gout_apm_mailbox_ap_aurmcuns0_pclk", "dout_apm_noc",
+	     CLK_CON_GAT_CLK_BLK_APM_UID_MAILBOX_AP_AURMCUNS0_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_MAILBOX_AP_AURMCUNS1_PCLK,
+	     "gout_apm_mailbox_ap_aurmcuns1_pclk", "dout_apm_noc",
+	     CLK_CON_GAT_CLK_BLK_APM_UID_MAILBOX_AP_AURMCUNS1_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_MAILBOX_AP_AURMCUNS2_PCLK,
+	     "gout_apm_mailbox_ap_aurmcuns2_pclk", "dout_apm_noc",
+	     CLK_CON_GAT_CLK_BLK_APM_UID_MAILBOX_AP_AURMCUNS2_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_MAILBOX_AP_AURMCUNS3_PCLK,
+	     "gout_apm_mailbox_ap_aurmcuns3_pclk", "dout_apm_noc",
+	     CLK_CON_GAT_CLK_BLK_APM_UID_MAILBOX_AP_AURMCUNS3_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_MAILBOX_AP_AURMCUNS4_PCLK,
+	     "gout_apm_mailbox_ap_aurmcuns4_pclk", "dout_apm_noc",
+	     CLK_CON_GAT_CLK_BLK_APM_UID_MAILBOX_AP_AURMCUNS4_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_MAILBOX_AP_AURMCUTZ_PCLK,
+	     "gout_apm_mailbox_ap_aurmcutz_pclk", "dout_apm_noc",
+	     CLK_CON_GAT_CLK_BLK_APM_UID_MAILBOX_AP_AURMCUTZ_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_MAILBOX_TPU_AURMCU_PCLK,
+	     "gout_apm_mailbox_tpu_aurmcu_pclk", "dout_apm_noc",
+	     CLK_CON_GAT_CLK_BLK_APM_UID_MAILBOX_TPU_AURMCU_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_PMU_ACLK, "gout_apm_pmu_aclk", "dout_apm_noc",
+	     CLK_CON_GAT_CLK_BLK_APM_UID_PMU_IPCLKPORT_ACLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_CLK_APM_GREBE_DBGCORE_CLK,
+	     "gout_apm_clk_apm_grebe_dbgcore_clk", "dout_apm_noc",
+	     CLK_CON_GAT_CLK_BLK_APM_UID_RSTNSYNC_CLK_APM_GREBE_DBGCORE_IPCLKPORT_CLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_CLK_APM_GREBE_CLK, "gout_apm_clk_apm_grebe_clk",
+	     "dout_apm_noc",
+	     CLK_CON_GAT_CLK_BLK_APM_UID_RSTNSYNC_CLK_APM_GREBE_IPCLKPORT_CLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_CLK_APM_I3C_PMIC_CLK, "gout_apm_clk_apm_i3c_pmic_clk",
+	     "dout_apm_i3c_pmic",
+	     CLK_CON_GAT_CLK_BLK_APM_UID_RSTNSYNC_CLK_APM_I3C_PMIC_IPCLKPORT_CLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_SR_CLK_APM_NOC_CLK, "gout_apm_sr_clk_apm_noc_clk",
+	     "dout_apm_noc",
+	     CLK_CON_GAT_CLK_BLK_APM_UID_RSTNSYNC_SR_CLK_APM_NOC_IPCLKPORT_CLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_SR_CLK_APM_NOC_LH_CLK,
+	     "gout_apm_sr_clk_apm_noc_lh_clk", "dout_apm_noc_lh",
+	     CLK_CON_GAT_CLK_BLK_APM_UID_RSTNSYNC_SR_CLK_APM_NOC_LH_IPCLKPORT_CLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_SLH_AXI_MI_LP_AOC_ALIVE_I_CLK,
+	     "gout_apm_slh_axi_mi_lp_aoc_alive_i_clk", "dout_apm_noc_lh",
+	     CLK_CON_GAT_CLK_BLK_APM_UID_SLH_AXI_MI_LP_AOC_ALIVE_IPCLKPORT_I_CLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_SLH_AXI_MI_P_ALIVE_I_CLK,
+	     "gout_apm_slh_axi_mi_p_alive_i_clk", "dout_apm_noc_lh",
+	     CLK_CON_GAT_CLK_BLK_APM_UID_SLH_AXI_MI_P_ALIVE_IPCLKPORT_I_CLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_SLH_AXI_SI_LG_SCAN2DRAM_I_CLK,
+	     "gout_apm_slh_axi_si_lg_scan2dram_i_clk", "dout_apm_noc_lh",
+	     CLK_CON_GAT_CLK_BLK_APM_UID_SLH_AXI_SI_LG_SCAN2DRAM_IPCLKPORT_I_CLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_SLH_AXI_SI_LP_ALIVE_CPUCL0_I_CLK,
+	     "gout_apm_slh_axi_si_lp_alive_cpucl0_i_clk", "dout_apm_noc_lh",
+	     CLK_CON_GAT_CLK_BLK_APM_UID_SLH_AXI_SI_LP_ALIVE_CPUCL0_IPCLKPORT_I_CLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_SYSMMU_S0_ALIVE_CLK, "gout_apm_sysmmu_s0_alive_clk",
+	     "dout_apm_noc",
+	     CLK_CON_GAT_CLK_BLK_APM_UID_SYSMMU_S0_ALIVE_IPCLKPORT_CLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_SYSREG_APM_CUSTOM_PCLK,
+	     "gout_apm_sysreg_apm_custom_pclk", "dout_apm_noc",
+	     CLK_CON_GAT_CLK_BLK_APM_UID_SYSREG_APM_CUSTOM_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_XIU_D_ALIVE_ACLK, "gout_apm_xiu_d_alive_aclk",
+	     "dout_apm_noc",
+	     CLK_CON_GAT_CLK_BLK_APM_UID_XIU_D_ALIVE_IPCLKPORT_ACLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_CMU_BOOST_OPTION1, "gout_cmu_boost_option1",
+	     "dout_apm_boost",
+	     CLK_CON_GAT_CLK_CMU_BOOST_OPTION1,
+	     21, 0, 0),
+	GATE(CLK_GOUT_NOCL0_BOOST_OPTION1, "gout_nocl0_boost_option1",
+	     "dout_apm_boost",
+	     CLK_CON_GAT_CLK_NOCL0_BOOST_OPTION1,
+	     21, 0, 0),
+	GATE(CLK_GOUT_NOCL1B_BOOST_OPTION1, "gout_nocl1b_boost_option1",
+	     "dout_apm_boost",
+	     CLK_CON_GAT_CLK_NOCL1B_BOOST_OPTION1,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_FUNC, "gout_apm_func", "mout_apm_func",
+	     CLK_CON_GAT_GATE_CLKCMU_APM_FUNC,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_APBIF_GPIO_ALIVE_PCLK,
+	     "gout_apm_apbif_gpio_alive_pclk", "dout_apm_noc",
+	     CLK_CON_GAT_GOUT_BLK_APM_UID_APBIF_GPIO_ALIVE_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_APBIF_GPIO_FAR_ALIVE_PCLK,
+	     "gout_apm_apbif_gpio_far_alive_pclk", "dout_apm_noc",
+	     CLK_CON_GAT_GOUT_BLK_APM_UID_APBIF_GPIO_FAR_ALIVE_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_APBIF_PMU_ALIVE_PCLK, "gout_apm_apbif_pmu_alive_pclk",
+	     "dout_apm_noc",
+	     CLK_CON_GAT_GOUT_BLK_APM_UID_APBIF_PMU_ALIVE_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_APM_USI0_UART_IPCLK, "gout_apm_apm_usi0_uart_ipclk",
+	     "dout_apm_usi0_uart",
+	     CLK_CON_GAT_GOUT_BLK_APM_UID_APM_USI0_UART_IPCLKPORT_IPCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_APM_USI0_UART_PCLK, "gout_apm_apm_usi0_uart_pclk",
+	     "dout_apm_noc",
+	     CLK_CON_GAT_GOUT_BLK_APM_UID_APM_USI0_UART_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_APM_USI0_USI_IPCLK, "gout_apm_apm_usi0_usi_ipclk",
+	     "dout_apm_usi0_usi",
+	     CLK_CON_GAT_GOUT_BLK_APM_UID_APM_USI0_USI_IPCLKPORT_IPCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_APM_USI0_USI_PCLK, "gout_apm_apm_usi0_usi_pclk",
+	     "dout_apm_noc",
+	     CLK_CON_GAT_GOUT_BLK_APM_UID_APM_USI0_USI_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_APM_USI1_UART_INT_IPCLK,
+	     "gout_apm_apm_usi1_uart_int_ipclk", "dout_apm_usi1_uart",
+	     CLK_CON_GAT_GOUT_BLK_APM_UID_APM_USI1_UART_INT_IPCLKPORT_IPCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_APM_USI1_UART_INT_PCLK,
+	     "gout_apm_apm_usi1_uart_int_pclk", "dout_apm_noc",
+	     CLK_CON_GAT_GOUT_BLK_APM_UID_APM_USI1_UART_INT_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_D_TZPC_APM_PCLK, "gout_apm_d_tzpc_apm_pclk",
+	     "dout_apm_noc",
+	     CLK_CON_GAT_GOUT_BLK_APM_UID_D_TZPC_APM_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_GPC_APM_PCLK, "gout_apm_gpc_apm_pclk",
+	     "dout_apm_noc",
+	     CLK_CON_GAT_GOUT_BLK_APM_UID_GPC_APM_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_GREBEINTEGRATION_HCLK,
+	     "gout_apm_grebeintegration_hclk", "dout_apm_noc",
+	     CLK_CON_GAT_GOUT_BLK_APM_UID_GREBEINTEGRATION_IPCLKPORT_HCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_INTMEM_ACLK, "gout_apm_intmem_aclk", "dout_apm_noc",
+	     CLK_CON_GAT_GOUT_BLK_APM_UID_INTMEM_IPCLKPORT_ACLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_INTMEM_PCLK, "gout_apm_intmem_pclk", "dout_apm_noc",
+	     CLK_CON_GAT_GOUT_BLK_APM_UID_INTMEM_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_LH_AXI_MI_IG_SWD_I_CLK,
+	     "gout_apm_lh_axi_mi_ig_swd_i_clk", "dout_apm_noc",
+	     CLK_CON_GAT_GOUT_BLK_APM_UID_LH_AXI_MI_IG_SWD_IPCLKPORT_I_CLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_LH_AXI_SI_D_ALIVE_I_CLK,
+	     "gout_apm_lh_axi_si_d_alive_i_clk", "dout_apm_noc",
+	     CLK_CON_GAT_GOUT_BLK_APM_UID_LH_AXI_SI_D_ALIVE_IPCLKPORT_I_CLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_MAILBOX_APM_AOC_PCLK, "gout_apm_mailbox_apm_aoc_pclk",
+	     "dout_apm_noc",
+	     CLK_CON_GAT_GOUT_BLK_APM_UID_MAILBOX_APM_AOC_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_MAILBOX_APM_AP_PCLK, "gout_apm_mailbox_apm_ap_pclk",
+	     "dout_apm_noc",
+	     CLK_CON_GAT_GOUT_BLK_APM_UID_MAILBOX_APM_AP_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_MAILBOX_APM_GSA_PCLK, "gout_apm_mailbox_apm_gsa_pclk",
+	     "dout_apm_noc",
+	     CLK_CON_GAT_GOUT_BLK_APM_UID_MAILBOX_APM_GSA_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_MAILBOX_APM_SWD_PCLK, "gout_apm_mailbox_apm_swd_pclk",
+	     "dout_apm_noc",
+	     CLK_CON_GAT_GOUT_BLK_APM_UID_MAILBOX_APM_SWD_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_MAILBOX_APM_TPU_PCLK, "gout_apm_mailbox_apm_tpu_pclk",
+	     "dout_apm_noc",
+	     CLK_CON_GAT_GOUT_BLK_APM_UID_MAILBOX_APM_TPU_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_MAILBOX_AP_DBGCORE_PCLK,
+	     "gout_apm_mailbox_ap_dbgcore_pclk", "dout_apm_noc",
+	     CLK_CON_GAT_GOUT_BLK_APM_UID_MAILBOX_AP_DBGCORE_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_PMU_INTR_GEN_PCLK, "gout_apm_pmu_intr_gen_pclk",
+	     "dout_apm_noc",
+	     CLK_CON_GAT_GOUT_BLK_APM_UID_PMU_INTR_GEN_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_ROM_CRC32_HOST_ACLK, "gout_apm_rom_crc32_host_aclk",
+	     "dout_apm_noc",
+	     CLK_CON_GAT_GOUT_BLK_APM_UID_ROM_CRC32_HOST_IPCLKPORT_ACLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_ROM_CRC32_HOST_PCLK, "gout_apm_rom_crc32_host_pclk",
+	     "dout_apm_noc",
+	     CLK_CON_GAT_GOUT_BLK_APM_UID_ROM_CRC32_HOST_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_CLK_APM_NOC_CLK, "gout_apm_clk_apm_noc_clk",
+	     "dout_apm_noc",
+	     CLK_CON_GAT_GOUT_BLK_APM_UID_RSTNSYNC_CLK_APM_NOC_IPCLKPORT_CLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_SR_CLK_APM_USI0_UART_CLK,
+	     "gout_apm_sr_clk_apm_usi0_uart_clk", "dout_apm_usi0_uart",
+	     CLK_CON_GAT_GOUT_BLK_APM_UID_RSTNSYNC_SR_CLK_APM_USI0_UART_IPCLKPORT_CLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_SR_CLK_APM_USI0_USI_CLK,
+	     "gout_apm_sr_clk_apm_usi0_usi_clk", "dout_apm_usi0_usi",
+	     CLK_CON_GAT_GOUT_BLK_APM_UID_RSTNSYNC_SR_CLK_APM_USI0_USI_IPCLKPORT_CLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_SR_CLK_APM_USI1_UART_INT_CLK,
+	     "gout_apm_sr_clk_apm_usi1_uart_int_clk", "dout_apm_usi1_uart",
+	     CLK_CON_GAT_GOUT_BLK_APM_UID_RSTNSYNC_SR_CLK_APM_USI1_UART_INT_IPCLKPORT_CLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_RTC_PCLK, "gout_apm_rtc_pclk", "dout_apm_noc",
+	     CLK_CON_GAT_GOUT_BLK_APM_UID_RTC_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_SSMT_D_ALIVE_ACLK, "gout_apm_ssmt_d_alive_aclk",
+	     "dout_apm_noc",
+	     CLK_CON_GAT_GOUT_BLK_APM_UID_SSMT_D_ALIVE_IPCLKPORT_ACLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_SSMT_D_ALIVE_PCLK, "gout_apm_ssmt_d_alive_pclk",
+	     "dout_apm_noc",
+	     CLK_CON_GAT_GOUT_BLK_APM_UID_SSMT_D_ALIVE_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_SSMT_LP_ALIVE_CPUCL0_ACLK,
+	     "gout_apm_ssmt_lp_alive_cpucl0_aclk", "dout_apm_noc",
+	     CLK_CON_GAT_GOUT_BLK_APM_UID_SSMT_LP_ALIVE_CPUCL0_IPCLKPORT_ACLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_SSMT_LP_ALIVE_CPUCL0_PCLK,
+	     "gout_apm_ssmt_lp_alive_cpucl0_pclk", "dout_apm_noc",
+	     CLK_CON_GAT_GOUT_BLK_APM_UID_SSMT_LP_ALIVE_CPUCL0_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_SS_DBGCORE_SS_DBGCORE_HCLK,
+	     "gout_apm_ss_dbgcore_ss_dbgcore_hclk", "dout_apm_noc",
+	     CLK_CON_GAT_GOUT_BLK_APM_UID_SS_DBGCORE_IPCLKPORT_SS_DBGCORE_IPCLKPORT_HCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_SYSMMU_S0_PMMU0_ALIVE_CLK,
+	     "gout_apm_sysmmu_s0_pmmu0_alive_clk", "dout_apm_noc",
+	     CLK_CON_GAT_GOUT_BLK_APM_UID_SYSMMU_S0_PMMU0_ALIVE_IPCLKPORT_CLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_SYSREG_APM_PCLK, "gout_apm_sysreg_apm_pclk",
+	     "dout_apm_noc",
+	     CLK_CON_GAT_GOUT_BLK_APM_UID_SYSREG_APM_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_TRTC_PCLK, "gout_apm_trtc_pclk", "dout_apm_noc",
+	     CLK_CON_GAT_GOUT_BLK_APM_UID_TRTC_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_WDT_APM_PCLK, "gout_apm_wdt_apm_pclk",
+	     "dout_apm_noc",
+	     CLK_CON_GAT_GOUT_BLK_APM_UID_WDT_APM_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_APM_XIU_DP_ALIVE_ACLK, "gout_apm_xiu_dp_alive_aclk",
+	     "dout_apm_noc",
+	     CLK_CON_GAT_GOUT_BLK_APM_UID_XIU_DP_ALIVE_IPCLKPORT_ACLK,
+	     21, CLK_IS_CRITICAL, 0),
+};
+
+static const struct samsung_cmu_info apm_cmu_info __initconst = {
+	.mux_clks		= apm_mux_clks,
+	.nr_mux_clks		= ARRAY_SIZE(apm_mux_clks),
+	.div_clks		= apm_div_clks,
+	.nr_div_clks		= ARRAY_SIZE(apm_div_clks),
+	.gate_clks		= apm_gate_clks,
+	.nr_gate_clks		= ARRAY_SIZE(apm_gate_clks),
+	.fixed_clks		= apm_fixed_clks,
+	.nr_fixed_clks		= ARRAY_SIZE(apm_fixed_clks),
+	.nr_clk_ids		= CLKS_NR_APM,
+	.clk_regs		= apm_clk_regs,
+	.nr_clk_regs		= ARRAY_SIZE(apm_clk_regs),
+	.sysreg_clk_regs	= drcg_memclk_sysreg,
+	.nr_sysreg_clk_regs	= ARRAY_SIZE(drcg_memclk_sysreg),
+	.auto_clock_gate	= true,
+	.gate_dbg_offset	= GS301_GATE_DBG_OFFSET,
+	.drcg_offset		= GS301_DRCG_EN_OFFSET,
+	.memclk_offset		= GS301_MEMCLK_OFFSET,
+};
+
+static void __init gs301_cmu_apm_init(struct device_node *np)
+{
+	if (IS_ERR(gs301_register_input(np, APM_OSCCLK, "oscclk")))
+		return;
+
+	exynos_arm64_register_cmu(NULL, np, &apm_cmu_info);
+}
+
+CLK_OF_DECLARE(gs301_cmu_apm, "google,gs301-cmu-apm",
+	       gs301_cmu_apm_init);
-- 
2.98.0

