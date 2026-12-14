Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=141.14.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797282941;
	b=10qopdcLkpCAxnuIvtTKoFWNWZxdoyMF7qlWJjw+gMxS7uL8Xj6EXUCV7nSPccunhVM2
	 z7VXEUvdUSBHsm1DbaEsBfHD5OLk6jE4Di6e1A9ovQ41km3S+WVTe1CdMOn5eUgwAsM4t
	 ZIBNgMn950Swf3p93NoP4cF0ps9GiAHrl6eCVTJVk+cQqQDUPQutOQ7D+iJ8/bgyTqn5t
	 /+AZCxBUKo/wCdD9DGjVkKLACXUG60ATNWmwr+B8MT1Q6DAur8xxAkW0OnsxBvHUVfuyK
	 P/p1JDmVyo+f5icJ3AKdktwykh8WenZkJeYRjmMNSyX+LYep72nmlEnDtN4WjnzI7lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797282941;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:DKIM-Signature;
	bh=k5w2830g5MX6qcGBsZdPPOQ9Kgiz5udpMr9nJpNHBKM=;
	b=wu59WO+l0gQVjN9AtB+yMd5k1QmN64ptAsShIXCyGwvIY2ijOMG0o9U9OnvSS+Ltk0DF
	 5LrfcRVu3Sr4+fB74lznfu6tltD4qpW3zCT0R6IXA0Nz86ezLKpElFkV9Y07VD/8/Iuts
	 bf5PMd4Q2bvJvIIe/ns/mMcPmps/4YkUnBtoMGScx+Uw4xhxnkyYB+8pJLv5Jk8uTu97Z
	 65DLfP4QZhDZ1FspUhdf6jiGCQabra2hU8bpnh8v4vG1EUwqlcwJvLf5ltvKzC6LCcYd/
	 K1qHpXXrcziV+m05pOCXv/xhLPNQ+sFYCVrClenk+1mB6fWXK/CRm8h7TTYDDH1O9pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=molgen.mpg.de;
	spf=pass smtp.mailfrom=molgen.mpg.de;
	dkim=pass header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=Av+ebLUv;
	arc=none smtp.remote-ip=141.14.17.11
Received: from mx3.molgen.mpg.de (mx3.molgen.mpg.de [141.14.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F35AE606A31D;
	Mon, 14 Dec 2026 21:15:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F35AE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=Av+ebLUv
Received: from abreu (ip-095-090-243-030.vkd79.pools.vodafone-ip.de [95.90.243.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id E49894C5E4F566;
	Mon, 14 Dec 2026 22:13:35 +0100 (CET)
From: Paul Menzel <pmenzel@molgen.mpg.de>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>
Cc: Paul Menzel <pmenzel@molgen.mpg.de>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	David Virag <virag.david003@gmail.com>,
	Umer Uddin <umer.uddin@mentallysanemainliners.org>,
	linux-watchdog@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org
Subject: [PATCH v2 3/3] arm64: dts: exynos: exynos7885: Add the watchdogs
Date: Mon, 14 Dec 2026 22:12:01 +0100
Message-ID: <20261214211201.1020786-8-pmenzel@molgen.mpg.de>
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
	t=1797282816; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=k5w2830g5MX6qcGBsZdPPOQ9Kgiz5udpMr9nJpNHBKM=; 
	b=Av+ebLUvIfikstaQeoR+RMhfIKIY4Phh9dl/yxDCUPcgLAJhw1Nbdn4bbEbTha4KFAnLm3MrlNIq
	IdMzqsfJ/UYNEL5CoUVxO3tC+lN93wieWPil7hZ5Lj3u3lFAJ8ys0W447UWTiygl5QGtVg0r2HkrPb
	CUQd4EyIBpNK3IB8OSo1tn5oN77bF9GeEwJGvtZ95vmatyNlgtDHNkbF4MIgQagu/Sr/DndPvAEwkg
	9zCvoeO4stQUcj6g0bohLCAOCMPjL1lL0iHfPJl5WLa9Rd8mVVd7YPIZfPR2ch+ZIOny97sLrQj9gJ
	Y90kuOmjrtNcWiaWbMOI9+BceF3Py+2Q==

Add the two watchdogs, at 0x10050000 (cluster 0) and 0x10060000
(cluster 1), disabled by default like on Exynos850. The cluster 1 one
follows Samsung’s vendor device tree for the SoC (SPI 233,
WDT_CLUSTER1 gate, OSCCLK as counter clock). The vendor device tree
does not describe the cluster 0 one; its address and SPI 232 were
probed on the SM-T510, where its interrupt becomes pending when it
expires with interrupts enabled, and its clock is the WDT_CLUSTER0
gate.

Tested on the Samsung Galaxy Tab A 10.1 (2019, Wi-Fi, SM-T510), whose
device tree enables both: each resets the SoC 60 s after an unexpected
close of its /dev/watchdog device.

Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>
---

Notes:
    Changes in v2:
    - Add the cluster 0 watchdog at 0x10050000 (SPI 232, WDT_CLUSTER0),
      label watchdog_cl0 and watchdog_cl1 (Sashiko).
    
    Prepared with Claude Code (claude-opus-5-5): vendor source lookup, the probe of the cluster 0 watchdog, the change, the commit message, the schema checks and the test runs on the SM-T510.

 arch/arm64/boot/dts/exynos/exynos7885.dtsi | 24 ++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/arch/arm64/boot/dts/exynos/exynos7885.dtsi b/arch/arm64/boot/dts/exynos/exynos7885.dtsi
index 6b994b487107e..d0405946fac7a 100644
--- a/arch/arm64/boot/dts/exynos/exynos7885.dtsi
+++ b/arch/arm64/boot/dts/exynos/exynos7885.dtsi
@@ -222,6 +222,30 @@ cmu_peri: clock-controller@10010000 {
 				      "dout_peri_usi2";
 		};
 
+		watchdog_cl0: watchdog@10050000 {
+			compatible = "samsung,exynos7885-wdt";
+			reg = <0x10050000 0x100>;
+			interrupts = <GIC_SPI 232 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&cmu_peri CLK_GOUT_WDT0_PCLK>, <&oscclk>;
+			clock-names = "watchdog", "watchdog_src";
+			samsung,syscon-phandle = <&pmu_system_controller>;
+			samsung,cluster-index = <0>;
+
+			status = "disabled";
+		};
+
+		watchdog_cl1: watchdog@10060000 {
+			compatible = "samsung,exynos7885-wdt";
+			reg = <0x10060000 0x100>;
+			interrupts = <GIC_SPI 233 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&cmu_peri CLK_GOUT_WDT1_PCLK>, <&oscclk>;
+			clock-names = "watchdog", "watchdog_src";
+			samsung,syscon-phandle = <&pmu_system_controller>;
+			samsung,cluster-index = <1>;
+
+			status = "disabled";
+		};
+
 		cmu_core: clock-controller@12000000 {
 			compatible = "samsung,exynos7885-cmu-core";
 			reg = <0x12000000 0x8000>;
-- 
2.54.0

