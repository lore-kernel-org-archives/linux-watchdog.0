Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=141.14.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796406831;
	b=IdMIYa3hRMZy2fZUcT6P3HSVYS3siJK0dpWXT/RMdj2mRVv7rPMpOLBAiG0yx0u4G7be
	 ds0QvJVmW6DCp5z/9paohf82riGgaMnbt0BbepO2GUb47FePDUN6tToJHloEtw5jSx+3o
	 mappB/ZXa8UHuLCH/l4zMDLXUbVfkUJkvW3bPLhdRCfffJ/q4LTv5PJbmvZmThnt5OdF0
	 AKWz3ETp8yWWCFGSzSxFgi8S/Z1gIL8VqNjVCKM786xyvlrMCHK4MbsWtxS+UqtsUjVzh
	 Lu4Tz2D3ktSmzivkjyoILYdpE0Z06Hu1bvaU6e7ow8j2TASFlnKJrXsICPqHuV7PjhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796406831;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:DKIM-Signature;
	bh=vTRUM/v59Xyq/csCp2EGxxLauulZhvZcfax+O5iPl8k=;
	b=bWizHKChde8PALbBru3pv20K9MkieS7u+qsP3uEJpfWGCiKCd/F7WHfG+X2HRsrD0gxA
	 UGK+qDSgxkoM2u8TWTb29U3udlcgTHgSnAhXVGI5u5iYlK05rFR6N/Fjn5jgj3YAHglaN
	 6ZAH9OaWbAtjr1GWj0WRe15JfX4vNAb5H6z7K8+bSDrsQ7g47OwBU3lkFNNuKsTM+hfSd
	 PHJW8YRcCeVIqFC7+H7vK0dWXm/ACjpiFwbxz2bPtj0ZVevf/NF23OfAeanyf/vazKqJI
	 0Y72a8pEewnjBuDrW/a5m2Gxmxa/didq0EoYdRBpvXI6Tdy9HDtB6BVzK2VSLjwA1+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=molgen.mpg.de;
	spf=pass smtp.mailfrom=molgen.mpg.de;
	dkim=pass header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=FCUEUdoc;
	arc=none smtp.remote-ip=141.14.17.11
Received: from mx3.molgen.mpg.de (mx3.molgen.mpg.de [141.14.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CC84606A322;
	Fri,  4 Dec 2026 17:53:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CC84606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=FCUEUdoc
Received: from abreu (ip-095-090-245-113.vkd79.pools.vodafone-ip.de [95.90.245.113])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id 804284C5B827B0;
	Fri, 04 Dec 2026 18:48:43 +0100 (CET)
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
Subject: [PATCH 3/3] arm64: dts: exynos: exynos7885: Add the watchdog
Date: Fri,  4 Dec 2026 18:48:12 +0100
Message-ID: <20261204174814.453359-4-pmenzel@molgen.mpg.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261204174814.453359-1-pmenzel@molgen.mpg.de>
References: <20261204174814.453359-1-pmenzel@molgen.mpg.de>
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
	t=1796406524; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=vTRUM/v59Xyq/csCp2EGxxLauulZhvZcfax+O5iPl8k=; 
	b=FCUEUdocAQBSgFrbtWiFgkBwzrV1PVa3TxuOidP0rqQoaZytJEsKRFEvzAZCclg3fL1rlKX1F8s/
	aHpTdu+1haUoqMDNblXF25C7ZhNuiO67pPuadduBbqCPTnFC2LpNnJfwxGZChYlaOvPoHurdmQ6oO7
	/kIX4o5uc2Jekn3mnwCwD5GKDd+Kl++owzLrrcMch/Zrwgpa4TCMbDVqy3PL0T1s/G5AbIF52IIN5b
	h8UcCsz4Ig7WaIUKAwjLOcTaCK6UppsqDWMFERg/aKwHqb12R0RVZ+TgbIQS1IzDD9F9PLp1tvKWut
	ljFT8fIASquO0oqcCn+XW9cSQzVbB6Pg==

Add the watchdog at 0x10060000, disabled by default like on Exynos850.
Interrupt, clocks and PMU handle follow Samsung’s vendor device tree for
the SoC (SPI 233, WDT_CLUSTER1 gate, OSCCLK as counter clock).

Tested on the Samsung Galaxy Tab A 10.1 (2019, Wi-Fi, SM-T510), whose
device tree enables the node: the watchdog resets the SoC 60 s after an
unexpected close of /dev/watchdog.

Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>
---

Notes:
    Prepared with Claude Code (claude-opus-5-5): vendor source lookup, the change, the commit message, the schema checks and the test runs on the SM-T510.

 arch/arm64/boot/dts/exynos/exynos7885.dtsi | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/arch/arm64/boot/dts/exynos/exynos7885.dtsi b/arch/arm64/boot/dts/exynos/exynos7885.dtsi
index 6b994b487107e..24711ea9467de 100644
--- a/arch/arm64/boot/dts/exynos/exynos7885.dtsi
+++ b/arch/arm64/boot/dts/exynos/exynos7885.dtsi
@@ -222,6 +222,17 @@ cmu_peri: clock-controller@10010000 {
 				      "dout_peri_usi2";
 		};
 
+		watchdog: watchdog@10060000 {
+			compatible = "samsung,exynos7885-wdt";
+			reg = <0x10060000 0x100>;
+			interrupts = <GIC_SPI 233 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&cmu_peri CLK_GOUT_WDT1_PCLK>, <&oscclk>;
+			clock-names = "watchdog", "watchdog_src";
+			samsung,syscon-phandle = <&pmu_system_controller>;
+
+			status = "disabled";
+		};
+
 		cmu_core: clock-controller@12000000 {
 			compatible = "samsung,exynos7885-cmu-core";
 			reg = <0x12000000 0x8000>;
-- 
2.54.0

