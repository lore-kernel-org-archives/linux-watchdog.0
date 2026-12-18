Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797570145;
	b=FWMEwZqtemMaZmEfLZaDPkNKq0bol06UoELRFjNmhns/P1g1tBWSjEmy7llwxB0CURAq
	 0Nm9mBElevbSsqMTk6lMYLvGYOXY4hYYS9zV5I8SxvroP747HYT/gI+LRrG2xKkqscn4s
	 KNc+YlIvBF/AFvR6aHyrRsSZb1c95Q2Dr31IVpIiZkVcYjhYRcEfozAp/FN8UpXD4oqku
	 2o38VyRGWQ/567T7XrB+FiC8j5ESGuPvgO/oo46XxcQrymbPC7Mpl3o2Ahj3dkAuhXK8I
	 cBcXmOl2fnTJNjHbB4Jj0e0gCL1brQU2fINtjFTaf8iRifmoT3lX7wtxPM6Vhkvpx3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797570145;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=D60tHa95T9H5IdpIKGc4HTAgngzt/5Ggxrg1mWuNq+Y=;
	b=XgvRSpzjyaLypy0BUEIo5WJOdkyrHBOYpM/x+rsl3rwhykcymk9kJnLXfHgHWBmQlQR3
	 PDLLgcSNKNMsLRqn8vT1RKQvrStEUDQKmJ2lPO5Y2GMHJtmPi6dZeTShFZPCXmX7+SB5n
	 PG9zoSHsZkoKpnSkvOjEyGIdIhUno+RJwevKbsdANxPlFEOW7Q2FtLZaj37wenx6J36EJ
	 2hqlqWu3qDRFXR6xLjlsSBexEOzKoMawRSpNPXA7KNEQ+zTtFFssDFwD4z+cEGZ4RXHnf
	 WVNDTVVqeB8LPRpaz+BUJDnHMmaOuSaXexA1xKVy62iJIY/aUD7izhEyVLLg4Fw5IrA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cNG4tVrb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35F36606A334;
	Fri, 18 Dec 2026 05:02:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cNG4tVrb
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797570144;
	b=zpu1NHzEfqp7Oo7CEIZmPZdQToYSkfCN8SK9smchJ7ONGfftba2hhAdeeyjpqPQJAjU6
	 qgpIgjFBOYRqxiqEhFrE90vuVORyG60QrAZPK9RGXNEmMwjm9/R1Y+lNUTN81A4ZDoMFH
	 UIUR+eYCiqjL3CO73aoroZf67k+AFnxv3Lk3ocxPvvqW5FG+YgEbUNOBi581GPVzRo+tW
	 9VV4tOJYj3/R5UCPEBV3mW3Dq4IApZ1ahLS6TjY5cZi6EsA5zolMrgFAmnJE8IRNUzSxd
	 102DSqPkbMjcNjakRIJwmBnhUr/RyIr7qY2+ynD2kkR2DuaZ0MhjCTRylNvOG574t0g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797570144;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=D60tHa95T9H5IdpIKGc4HTAgngzt/5Ggxrg1mWuNq+Y=;
	b=AgXB4GttQY9t+NMep08YsY67wWKI6cna4mV8TlPrvk8WbsQCC3Og5LkFwSu2uLowMqwX
	 641Fe2yjKJSX+QDm0ah/JWGlmnwRgZ2vlX7P6Dan5EPeXlTz56RA33tWRkYTc+1h1LLNp
	 VZdsm+AHTtYoOQVcbT07HsHbRCpEiSmI0dm6sRJqaOAlLGPiNSVv+8FzfgnU2d+Sho9ei
	 A9A+tdREknD+PRP/MNCaA4KdV3pojnsseNW6+0VkJToNfp0SiDR2IH7z+IiGMstvOwd76
	 EegQAVTj0NguhYCiiutcdC0jC/c90ScbqQl/0AryrvyeQAPj2E8Ma4vuWKhVZcuVoBQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 82B4C1F000D9;
	Fri, 18 Dec 2026 05:02:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797570144;
	bh=D60tHa95T9H5IdpIKGc4HTAgngzt/5Ggxrg1mWuNq+Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=cNG4tVrbULI7cNX35GKWDHMltc8tXmXRDex8muNXRs3LVFssu4UhSJOYQOcia2vOS
	 pFWrzf+na4xSQbO1iNo6rgiQHbTNBBm2qIgwZO3bATEsGIF0zDui4a4I+YBFT9lhDf
	 p7L95fJ7aPmwLE0wJWg1OJ0F9Rlv9Vu5NUS42LpVhAXLnYsSUHnAEYhG91ZVTeuUFs
	 745+1PZiIcYYkwOALcLwGMwxeLnneamTn9YlHofnkjaGEI3Sr55ZYnRfv29typDbMp
	 qHQb+WyLZ1OaVBnMX//s501LHrum7/4nJh/Wqg6aH/KZJwZT8iq7GIdCSZqTQuHvfO
	 3OZ691/dlHsaw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CC490495EF;
	Fri, 18 Dec 2026 05:02:22 +0000 (UTC)
From: Haipeng Lin via B4 Relay <devnull+jimmie.lin.gmail.com@kernel.org>
Date: Fri, 18 Dec 2026 00:02:11 -0500
Subject: [PATCH 5/6] arm64: dts: mediatek: add MT6835 SoC
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261218-b4-mt6835-minimal-v1-5-3020a777e8e6@gmail.com>
References: <20261218-b4-mt6835-minimal-v1-0-3020a777e8e6@gmail.com>
In-Reply-To: <20261218-b4-mt6835-minimal-v1-0-3020a777e8e6@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Sean Wang <sean.wang@mediatek.com>, 
 Wim Van Sebroeck <wim@linux-watchdog.org>, 
 Guenter Roeck <linux@roeck-us.net>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-watchdog@vger.kernel.org, Haipeng Lin <jimmie.lin@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797570141; l=12343;
 i=jimmie.lin@gmail.com; s=20261011; h=from:subject:message-id;
 bh=33/tI2B3L8n5QaTaKz4i98OlQk8C4d/Nigru+blHeAA=;
 b=9kEAvXn2NDpmU0WwYqTBeFxbTe8myQC+sDbzgnV2s2aTosbH6F+4h4MIWplhX2eG6TnWWddW4
 TUGk4lXebEoD8uUVY/jnuvbznJ72evY9WO5lqub9X4K2gSDubdhmkyb
X-Developer-Key: i=jimmie.lin@gmail.com; a=ed25519;
 pk=3KDRF1RQ/9A7ZUVTdRVEZnVrGltdmq1bRocsOYeXezI=
X-Endpoint-Received: by B4 Relay for jimmie.lin@gmail.com/20261011 with
 auth_id=1164
X-Original-From: Haipeng Lin <jimmie.lin@gmail.com>
Reply-To: jimmie.lin@gmail.com
Content-Transfer-Encoding: 7bit

From: Haipeng Lin <jimmie.lin@gmail.com>

Add the initial devicetree for the MediaTek MT6835 (Dimensity 6300, also
sold as MT8755), an octa-core SoC with six Cortex-A55 and two Cortex-A76
cores in a single DynamIQ cluster.

This describes the blocks supported by existing mainline drivers:
- CPUs, cache hierarchy, capacities, and cpufreq-hw performance domains
  (MCUPM firmware populates the frequency tables in SRAM at the same
  offsets as MT8192: 650 MHz - 2.0 GHz on A55, 700 MHz - 2.6 GHz on
  A76). Cache geometry was read from CCSIDR_EL1 on every core (private
  per-core L2, shared 1 MiB L3).
- PSCI core-off (0x10000) and cluster-off (0x1010001) idle states and
  the system timer used as the broadcast timer.
- GICv3 with per-cluster PPI partitions for the A55 and A76 PMUs.
- Architected timer (firmware sets CNTFRQ_EL0 to 13 MHz on all cores).
- TOPRGU watchdog.

Addresses, interrupts, CPU capacities, and idle latencies follow
MediaTek's downstream mt6835.dts [1] and were verified on hardware.

[1] https://github.com/MotorolaMobilityLLC/kernel-mtk/blob/MMI-W1WEOS36.48-22-3-3-4-9/arch/arm64/boot/dts/mediatek/mt6835.dts

Signed-off-by: Haipeng Lin <jimmie.lin@gmail.com>

---
The watchdog node depends on "watchdog: mediatek: add MT6835" (patch 3
of this series) for mtk_wdt to probe, in order for the Motorola Moto
Pad (2026) to stay booted for longer than 31 s (LK set watchdog)
---
 arch/arm64/boot/dts/mediatek/mt6835.dtsi | 426 +++++++++++++++++++++++++++++++
 1 file changed, 426 insertions(+)

diff --git a/arch/arm64/boot/dts/mediatek/mt6835.dtsi b/arch/arm64/boot/dts/mediatek/mt6835.dtsi
new file mode 100644
index 000000000000..a3e57f5e4df7
--- /dev/null
+++ b/arch/arm64/boot/dts/mediatek/mt6835.dtsi
@@ -0,0 +1,426 @@
+// SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+/*
+ * MediaTek MT6835 (Dimensity 6300, also sold as MT8755) SoC.
+ *
+ * Copyright (c) 2026 Haipeng Lin <jimmie.lin@gmail.com>
+ */
+
+#include <dt-bindings/interrupt-controller/arm-gic.h>
+#include <dt-bindings/interrupt-controller/irq.h>
+
+/ {
+	compatible = "mediatek,mt6835";
+	interrupt-parent = <&gic>;
+	#address-cells = <2>;
+	#size-cells = <2>;
+
+	cpus {
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		cpu0: cpu@0 {
+			device_type = "cpu";
+			compatible = "arm,cortex-a55";
+			reg = <0x000>;
+			enable-method = "psci";
+			capacity-dmips-mhz = <383>;
+			cpu-idle-states = <&cpu_off_l &cluster_off_l>;
+			i-cache-size = <32768>;
+			i-cache-line-size = <64>;
+			i-cache-sets = <128>;
+			d-cache-size = <32768>;
+			d-cache-line-size = <64>;
+			d-cache-sets = <128>;
+			next-level-cache = <&l2_0>;
+			performance-domains = <&performance 0>;
+			#cooling-cells = <2>;
+
+			l2_0: l2-cache {
+				compatible = "cache";
+				cache-level = <2>;
+				cache-size = <131072>;
+				cache-line-size = <64>;
+				cache-sets = <512>;
+				cache-unified;
+				next-level-cache = <&l3_0>;
+			};
+		};
+
+		cpu1: cpu@100 {
+			device_type = "cpu";
+			compatible = "arm,cortex-a55";
+			reg = <0x100>;
+			enable-method = "psci";
+			capacity-dmips-mhz = <383>;
+			cpu-idle-states = <&cpu_off_l &cluster_off_l>;
+			i-cache-size = <32768>;
+			i-cache-line-size = <64>;
+			i-cache-sets = <128>;
+			d-cache-size = <32768>;
+			d-cache-line-size = <64>;
+			d-cache-sets = <128>;
+			next-level-cache = <&l2_1>;
+			performance-domains = <&performance 0>;
+			#cooling-cells = <2>;
+
+			l2_1: l2-cache {
+				compatible = "cache";
+				cache-level = <2>;
+				cache-size = <131072>;
+				cache-line-size = <64>;
+				cache-sets = <512>;
+				cache-unified;
+				next-level-cache = <&l3_0>;
+			};
+		};
+
+		cpu2: cpu@200 {
+			device_type = "cpu";
+			compatible = "arm,cortex-a55";
+			reg = <0x200>;
+			enable-method = "psci";
+			capacity-dmips-mhz = <383>;
+			cpu-idle-states = <&cpu_off_l &cluster_off_l>;
+			i-cache-size = <32768>;
+			i-cache-line-size = <64>;
+			i-cache-sets = <128>;
+			d-cache-size = <32768>;
+			d-cache-line-size = <64>;
+			d-cache-sets = <128>;
+			next-level-cache = <&l2_2>;
+			performance-domains = <&performance 0>;
+			#cooling-cells = <2>;
+
+			l2_2: l2-cache {
+				compatible = "cache";
+				cache-level = <2>;
+				cache-size = <131072>;
+				cache-line-size = <64>;
+				cache-sets = <512>;
+				cache-unified;
+				next-level-cache = <&l3_0>;
+			};
+		};
+
+		cpu3: cpu@300 {
+			device_type = "cpu";
+			compatible = "arm,cortex-a55";
+			reg = <0x300>;
+			enable-method = "psci";
+			capacity-dmips-mhz = <383>;
+			cpu-idle-states = <&cpu_off_l &cluster_off_l>;
+			i-cache-size = <32768>;
+			i-cache-line-size = <64>;
+			i-cache-sets = <128>;
+			d-cache-size = <32768>;
+			d-cache-line-size = <64>;
+			d-cache-sets = <128>;
+			next-level-cache = <&l2_3>;
+			performance-domains = <&performance 0>;
+			#cooling-cells = <2>;
+
+			l2_3: l2-cache {
+				compatible = "cache";
+				cache-level = <2>;
+				cache-size = <131072>;
+				cache-line-size = <64>;
+				cache-sets = <512>;
+				cache-unified;
+				next-level-cache = <&l3_0>;
+			};
+		};
+
+		cpu4: cpu@400 {
+			device_type = "cpu";
+			compatible = "arm,cortex-a55";
+			reg = <0x400>;
+			enable-method = "psci";
+			capacity-dmips-mhz = <383>;
+			cpu-idle-states = <&cpu_off_l &cluster_off_l>;
+			i-cache-size = <32768>;
+			i-cache-line-size = <64>;
+			i-cache-sets = <128>;
+			d-cache-size = <32768>;
+			d-cache-line-size = <64>;
+			d-cache-sets = <128>;
+			next-level-cache = <&l2_4>;
+			performance-domains = <&performance 0>;
+			#cooling-cells = <2>;
+
+			l2_4: l2-cache {
+				compatible = "cache";
+				cache-level = <2>;
+				cache-size = <131072>;
+				cache-line-size = <64>;
+				cache-sets = <512>;
+				cache-unified;
+				next-level-cache = <&l3_0>;
+			};
+		};
+
+		cpu5: cpu@500 {
+			device_type = "cpu";
+			compatible = "arm,cortex-a55";
+			reg = <0x500>;
+			enable-method = "psci";
+			capacity-dmips-mhz = <383>;
+			cpu-idle-states = <&cpu_off_l &cluster_off_l>;
+			i-cache-size = <32768>;
+			i-cache-line-size = <64>;
+			i-cache-sets = <128>;
+			d-cache-size = <32768>;
+			d-cache-line-size = <64>;
+			d-cache-sets = <128>;
+			next-level-cache = <&l2_5>;
+			performance-domains = <&performance 0>;
+			#cooling-cells = <2>;
+
+			l2_5: l2-cache {
+				compatible = "cache";
+				cache-level = <2>;
+				cache-size = <131072>;
+				cache-line-size = <64>;
+				cache-sets = <512>;
+				cache-unified;
+				next-level-cache = <&l3_0>;
+			};
+		};
+
+		cpu6: cpu@600 {
+			device_type = "cpu";
+			compatible = "arm,cortex-a76";
+			reg = <0x600>;
+			enable-method = "psci";
+			capacity-dmips-mhz = <1024>;
+			cpu-idle-states = <&cpu_off_b &cluster_off_b>;
+			i-cache-size = <65536>;
+			i-cache-line-size = <64>;
+			i-cache-sets = <256>;
+			d-cache-size = <65536>;
+			d-cache-line-size = <64>;
+			d-cache-sets = <256>;
+			next-level-cache = <&l2_6>;
+			performance-domains = <&performance 1>;
+			#cooling-cells = <2>;
+
+			l2_6: l2-cache {
+				compatible = "cache";
+				cache-level = <2>;
+				cache-size = <262144>;
+				cache-line-size = <64>;
+				cache-sets = <512>;
+				cache-unified;
+				next-level-cache = <&l3_0>;
+			};
+		};
+
+		cpu7: cpu@700 {
+			device_type = "cpu";
+			compatible = "arm,cortex-a76";
+			reg = <0x700>;
+			enable-method = "psci";
+			capacity-dmips-mhz = <1024>;
+			cpu-idle-states = <&cpu_off_b &cluster_off_b>;
+			i-cache-size = <65536>;
+			i-cache-line-size = <64>;
+			i-cache-sets = <256>;
+			d-cache-size = <65536>;
+			d-cache-line-size = <64>;
+			d-cache-sets = <256>;
+			next-level-cache = <&l2_7>;
+			performance-domains = <&performance 1>;
+			#cooling-cells = <2>;
+
+			l2_7: l2-cache {
+				compatible = "cache";
+				cache-level = <2>;
+				cache-size = <262144>;
+				cache-line-size = <64>;
+				cache-sets = <512>;
+				cache-unified;
+				next-level-cache = <&l3_0>;
+			};
+		};
+
+		l3_0: l3-cache {
+			compatible = "cache";
+			cache-level = <3>;
+			cache-size = <1048576>;
+			cache-line-size = <64>;
+			cache-sets = <1024>;
+			cache-unified;
+		};
+
+		cpu-map {
+			cluster0 {
+				core0 {
+					cpu = <&cpu0>;
+				};
+
+				core1 {
+					cpu = <&cpu1>;
+				};
+
+				core2 {
+					cpu = <&cpu2>;
+				};
+
+				core3 {
+					cpu = <&cpu3>;
+				};
+
+				core4 {
+					cpu = <&cpu4>;
+				};
+
+				core5 {
+					cpu = <&cpu5>;
+				};
+
+				core6 {
+					cpu = <&cpu6>;
+				};
+
+				core7 {
+					cpu = <&cpu7>;
+				};
+			};
+		};
+
+		/*
+		 * PSCI core-off and cluster-off idle states. Deeper MCUSYS and
+		 * system states also involve the SPM and are omitted here.
+		 */
+		idle-states {
+			entry-method = "psci";
+
+			cpu_off_l: cpu-off-l {
+				compatible = "arm,idle-state";
+				arm,psci-suspend-param = <0x00010000>;
+				local-timer-stop;
+				entry-latency-us = <50>;
+				exit-latency-us = <100>;
+				min-residency-us = <1600>;
+			};
+
+			cpu_off_b: cpu-off-b {
+				compatible = "arm,idle-state";
+				arm,psci-suspend-param = <0x00010000>;
+				local-timer-stop;
+				entry-latency-us = <50>;
+				exit-latency-us = <100>;
+				min-residency-us = <1400>;
+			};
+
+			cluster_off_l: cluster-off-l {
+				compatible = "arm,idle-state";
+				arm,psci-suspend-param = <0x01010001>;
+				local-timer-stop;
+				entry-latency-us = <100>;
+				exit-latency-us = <250>;
+				min-residency-us = <2100>;
+			};
+
+			cluster_off_b: cluster-off-b {
+				compatible = "arm,idle-state";
+				arm,psci-suspend-param = <0x01010001>;
+				local-timer-stop;
+				entry-latency-us = <100>;
+				exit-latency-us = <250>;
+				min-residency-us = <1900>;
+			};
+		};
+	};
+
+	clk13m: fixed-factor-clock-13m {
+		compatible = "fixed-factor-clock";
+		#clock-cells = <0>;
+		clocks = <&clk26m>;
+		clock-div = <2>;
+		clock-mult = <1>;
+		clock-output-names = "clk13m";
+	};
+
+	clk26m: oscillator-26m {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		clock-frequency = <26000000>;
+		clock-output-names = "clk26m";
+	};
+
+	pmu-a55 {
+		compatible = "arm,cortex-a55-pmu";
+		interrupt-parent = <&gic>;
+		interrupts = <GIC_PPI 7 IRQ_TYPE_LEVEL_HIGH &ppi_cluster0>;
+	};
+
+	pmu-a76 {
+		compatible = "arm,cortex-a76-pmu";
+		interrupt-parent = <&gic>;
+		interrupts = <GIC_PPI 7 IRQ_TYPE_LEVEL_HIGH &ppi_cluster1>;
+	};
+
+	psci {
+		compatible = "arm,psci-1.0";
+		method = "smc";
+	};
+
+	soc {
+		compatible = "simple-bus";
+		#address-cells = <2>;
+		#size-cells = <2>;
+		ranges;
+
+		/*
+		 * CPU DVFS is managed by the MCUPM firmware started by the
+		 * bootloader; its frequency tables live in this SRAM.
+		 */
+		performance: performance-controller@11bc10 {
+			compatible = "mediatek,cpufreq-hw";
+			reg = <0 0x0011bc10 0 0x120>, <0 0x0011bd30 0 0x120>;
+			#performance-domain-cells = <1>;
+		};
+
+		gic: interrupt-controller@c000000 {
+			compatible = "arm,gic-v3";
+			reg = <0 0x0c000000 0 0x40000>,
+			      <0 0x0c040000 0 0x200000>;
+			#interrupt-cells = <4>;
+			#redistributor-regions = <1>;
+			interrupt-parent = <&gic>;
+			interrupt-controller;
+			interrupts = <GIC_PPI 9 IRQ_TYPE_LEVEL_HIGH 0>;
+
+			ppi-partitions {
+				ppi_cluster0: interrupt-partition-0 {
+					affinity = <&cpu0 &cpu1 &cpu2 &cpu3 &cpu4 &cpu5>;
+				};
+
+				ppi_cluster1: interrupt-partition-1 {
+					affinity = <&cpu6 &cpu7>;
+				};
+			};
+		};
+
+		watchdog: watchdog@1c007000 {
+			compatible = "mediatek,mt6835-wdt";
+			reg = <0 0x1c007000 0 0x100>;
+		};
+
+		/* Broadcast timer when CPUs enter idle states with local-timer-stop. */
+		systimer: timer@1c011000 {
+			compatible = "mediatek,mt6835-timer", "mediatek,mt6765-timer";
+			reg = <0 0x1c011000 0 0x1000>;
+			interrupts = <GIC_SPI 249 IRQ_TYPE_LEVEL_HIGH 0>;
+			clocks = <&clk13m>;
+		};
+	};
+
+	timer {
+		compatible = "arm,armv8-timer";
+		interrupts = <GIC_PPI 13 IRQ_TYPE_LEVEL_HIGH 0>,
+			     <GIC_PPI 14 IRQ_TYPE_LEVEL_HIGH 0>,
+			     <GIC_PPI 11 IRQ_TYPE_LEVEL_HIGH 0>,
+			     <GIC_PPI 10 IRQ_TYPE_LEVEL_HIGH 0>;
+	};
+};

-- 
2.56.1


