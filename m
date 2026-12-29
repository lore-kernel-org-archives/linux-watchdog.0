Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575814;
	b=MA/FXzbBw9nst9FWLkSO0ITJZPUq+Y5yNLUPw7WNjwWDuToSaSXKStxFofOBu87itR6a
	 Ik8BXLVAz7ShfERtffEpEpmEEHewaegdaTeZIEb1rxH8Jory1sX5dq/Bm5BV0pEuUAkYM
	 XsZ2EUhY6T4CE6jkl1jjjt++DwRDsG4yJ1mgXadQ/xA5IfS6m0ngQYVA5ERWxf1QC/Wcz
	 5e+yXX1ZpFlpRb4CMDQ+W+jmSMqdzQkWOwxrsBqkLIoTTi8q11laK1RR8boZ6A/RCFAkr
	 sMp40PiGtJa+ey4uS7hlWO0naTey+Od/2cTRz020gQ3SWscTmBdq9cmnPHnVRhnap2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575814;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uAg6OMZD0jafgN2Y7N4jL1Bn/NiEAAXaGLSLaYKsvyg=;
	b=JQDYi5VxMJjYS7rqivw27dvwl6iYQ+1S3TDwNLlSTPcsws6lZGK1JnBZD7XhdDKTFN/b
	 79NK9hza7AkYsddhgBzIP1tUH7z1EJeVGI9VtClrXqB4Nn8sz09lRiI3KRclI9nJXC/4+
	 3ced0I9mt8m5eW8vyIF0pU6TRTOu/aIXvKDtBuDrp2X7u6U3Bsq0wrHyRzxdkleSIQJOa
	 /q8QxqdBs1YKtHD78GQ3y7CET/OgxQ6DfLjM5bAKcVfekCsPnpMg4CHKme8wiRtwlLe92
	 ilBEF67/84tFC7jLO49UP8QxO5+fron4udHNnGd0FkKxXEkCUM1QKVzwPvQESc/Z1Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gfQ4O4ND;
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5660606A6B1
	for <linux-watchdog@vger.kernel.org>; Tue, 29 Dec 2026 20:23:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5660606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gfQ4O4ND
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-5623b93f4bdso25092601cf.1
        for <linux-watchdog@vger.kernel.org>; Tue, 29 Dec 2026 12:23:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575813; x=1799180613; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uAg6OMZD0jafgN2Y7N4jL1Bn/NiEAAXaGLSLaYKsvyg=;
        b=gfQ4O4NDgeKHTgF+bPzzM66G+1NfZxZOCxIc8NSJHv86YYnsxnVcqfSWSkhRGW+ioK
         x1ASrmGxNUhAnsJL8cQ/GJl2uERKv1TRMdT64SlAxvHTYQy3ySzjZGPvcLB6Z7gqQpXN
         +lSrAkhoFzpFvW2MOWDJaqfaEGTM6ewhViaeUT3jf0WYQJT1sGrhvw+AqQ0B1yab8s0U
         qAiwsecFBX+xP7YvMo+exPcNdybA6A+7JiGma5hYpPDatiXcgSsdLNmBeJ3bagnvga1j
         YtAw/S0wrHb5WtmqAoTyvyzQzfrbKiaztuUavN5RCglZxyA0V8S6xhPkllJoa0CoGZqd
         Aicg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575813; x=1799180613;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uAg6OMZD0jafgN2Y7N4jL1Bn/NiEAAXaGLSLaYKsvyg=;
        b=WcdA5hIh/B4M/pLd2sfVmjjShMbJouJ8T2snM1Pi1zrSboR9wszQNUQqPknUyxAh5q
         l6kt60HAXs/ADu4EyXkQoCFaihnRj8h1lyrt7fSGmGI7HYbVgbyQd1Sh814ZSc5SReOr
         Ndr88rd0eMhVof94nJNoOQ5MjPR6M4AFKnbGgKtwkNWTWZl90VExgUkAk5lBMDF1azE+
         lYwC+aIy/hk698DlrPVWZJCSm/krMlBj2f3JtBI6ZygEJHHEx3ufXXqTYRp8daN0Vgg9
         548vh6OQhavISpAkYPy3fSndlF/b1mzmCME/RvZEusU/f+R8sOgMlLLAWIHBibDGGM5A
         slCg==
X-Forwarded-Encrypted: i=1; AL+hErEW5GwczDhWXfXZ5pA02Fn2+YSeCY6hZUYxKGP98kFl+Bmc5VQ4E7TdqF4U7xDviNiU6X9pl9IWqEMgq3mZgQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHTuthi9jFzfMtJq/wrbS3umCKOXHw/nOXjZfl5gq6wXg9XsjP0
	MK1judbIr5/vfAHj/1XZYvtKKe9E29xBvO5cy82aTBg6IWBPALvYkqhG
X-Gm-Gg: AZFdTZfxeGZjd4W55v0HTjPjM32BiTGK1wrp1YhZKE3yCjpMz7Ts3JaDgftk/W8ivyL
	YjZ/kF6unpdipjFlhIC6dfg70l1s6go47oquBfLcwRQyaRn7yUTL4oHFStVUGxUGbNBWSy2hIk8
	hmHN+f/F80xZjD1ixgYunGGTtPTgCpcNkTfeuin/92/zJMaWhHPe+HsOtDG1NussR+k6uvYvFWI
	FPHLlRBnXCwiIRdfqlUlLvDJmhuQt9EUeHTGvpEwhJxIB7Z2SY8r3AF4SZthH+Oo26qHHbyzfbs
	T6eifUz4QWOZkziX2BcaDu2sjLB4QIPeiTypyPgyoGFH+U+uH8JAva/xQ9uV3K2jSuHgt9nowZQ
	Op17XNleG6hwAdtRafC3B5cI6lgA/tn4LDwCgKaT5j2ZS5XIsuDzOUx6Xs6Fd3N5mKo/PXhFDNV
	6XPvIhB0Rap3F8NYAFr0yCqF31Lq0G3SC6gMv6w6OEq712Y+zJRvhKMjQpd4ELVUeOZfGnS2t5g
	AkXgN6VopXGoxPnijeaZvUtIMrpIRlUZrVtQHw3ycaavApBtTdcJlwCpqfSuJruKxEh4D2a+iru
	VonsrSDeEBj0DtMcDtzZOhE+gQnPOHasR9zwKZW6T8RJ+sPLWkvKv9OrUyEVinjMWClXg6YR7uv
	p8E1Mb9SGzCeGj6uxZObxbXEc97rcWU8JbXILvxoqIPA4V7OdC7hba3Sb5CiJ
X-Received: by 2002:a05:622a:1654:b0:560:88d9:521e with SMTP id d75a77b69052e-5608f448ademr411595351cf.9.1798575812749;
        Tue, 29 Dec 2026 12:23:32 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5607c73cae7sm230888251cf.20.2026.12.29.12.23.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:23:32 -0800 (PST)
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
Subject: [PATCH 02/12] dt-bindings: clock: Add Google gs301 and gs401 clock controllers
Date: Tue, 29 Dec 2026 15:19:45 -0500
Message-ID: <20261229201955.731569-3-trijalsaha2012@gmail.com>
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

Describe the TOP, APM and MISC clock controllers of Google Tensor G3
(GS301) and Google Tensor G4 (GS401) and their clock IDs. These controllers
have the same register layout and clock IDs on both SoCs, so gs401 uses
gs301 as the fallback.

APM and MISC need the samsung,sysreg phandle because the registers for the
dynamic root clock gating and the memory clocks are in the system registers
of the block.

Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 .../bindings/clock/google,gs301-clock.yaml    | 140 +++++
 MAINTAINERS                                   |   2 +
 include/dt-bindings/clock/google,gs301.h      | 479 ++++++++++++++++++
 3 files changed, 621 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/clock/google,gs301-clock.yaml
 create mode 100644 include/dt-bindings/clock/google,gs301.h

diff --git a/Documentation/devicetree/bindings/clock/google,gs301-clock.yaml b/Documentation/devicetree/bindings/clock/google,gs301-clock.yaml
new file mode 100644
index 000000000000..f74fb15933d0
--- /dev/null
+++ b/Documentation/devicetree/bindings/clock/google,gs301-clock.yaml
@@ -0,0 +1,140 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/clock/google,gs301-clock.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Google GS301 (Tensor G3) and GS401 (Tensor G4) SoC clock controller
+
+maintainers:
+  - Trijal Saha <trijalsaha2012@gmail.com>
+
+description: >
+  The Tensor G3 and G4 Clock Management Units (CMUs) generate clocks for
+  different hardware domains. Each CMU has its own device tree node.
+  CMU_TOP derives clocks for other CMUs from a 24.576 MHz oscillator using
+  PLLs and dividers. CMU_APM and CMU_MISC also use the oscillator directly.
+
+  Clock IDs are defined in dt-bindings/clock/google,gs301.h.
+
+properties:
+  compatible:
+    oneOf:
+      - enum:
+          - google,gs301-cmu-top
+          - google,gs301-cmu-apm
+          - google,gs301-cmu-misc
+      - items:
+          - const: google,gs401-cmu-top
+          - const: google,gs301-cmu-top
+      - items:
+          - const: google,gs401-cmu-apm
+          - const: google,gs301-cmu-apm
+      - items:
+          - const: google,gs401-cmu-misc
+          - const: google,gs301-cmu-misc
+
+  reg:
+    description: 64 KiB CMU register window.
+    maxItems: 1
+
+  clocks:
+    minItems: 1
+    maxItems: 3
+
+  clock-names:
+    minItems: 1
+    maxItems: 3
+
+  "#clock-cells":
+    const: 1
+
+  samsung,sysreg:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description:
+      Phandle to the system registers of the same block, which control its
+      dynamic root clock gating and memory clocks.
+
+required:
+  - compatible
+  - reg
+  - "#clock-cells"
+  - clocks
+  - clock-names
+
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - google,gs301-cmu-top
+              - google,gs301-cmu-apm
+    then:
+      properties:
+        clocks:
+          items:
+            - description: External reference clock (24.576 MHz)
+
+        clock-names:
+          items:
+            - const: oscclk
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: google,gs301-cmu-misc
+    then:
+      properties:
+        clocks:
+          items:
+            - description: Misc bus clock (from CMU_TOP)
+            - description: Misc security clock (from CMU_TOP)
+            - description: External reference clock (24.576 MHz)
+
+        clock-names:
+          items:
+            - const: bus
+            - const: sss
+            - const: oscclk
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: google,gs301-cmu-top
+    then:
+      properties:
+        samsung,sysreg: false
+    else:
+      required:
+        - samsung,sysreg
+
+additionalProperties: false
+
+examples:
+  - |
+    clock-controller@26040000 {
+        compatible = "google,gs401-cmu-top", "google,gs301-cmu-top";
+        reg = <0x26040000 0x10000>;
+        #clock-cells = <1>;
+        clocks = <&ext_24_5m>;
+        clock-names = "oscclk";
+    };
+
+  - |
+    #include <dt-bindings/clock/google,gs301.h>
+
+    clock-controller@10010000 {
+        compatible = "google,gs401-cmu-misc", "google,gs301-cmu-misc";
+        reg = <0x10010000 0x10000>;
+        #clock-cells = <1>;
+        clocks = <&cmu_top CLK_DOUT_CMU_MISC_NOC>,
+                 <&cmu_top CLK_DOUT_CMU_MISC_SC>,
+                 <&ext_24_5m>;
+        clock-names = "bus", "sss", "oscclk";
+        samsung,sysreg = <&sysreg_misc>;
+    };
+
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index 93abbb315065..a130677314f8 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -11425,6 +11425,7 @@ S:	Maintained
 P:	Documentation/process/maintainer-soc-clean-dts.rst
 C:	irc://irc.oftc.net/pixel6-kernel-dev
 F:	Documentation/devicetree/bindings/clock/google,gs101-clock.yaml
+F:	Documentation/devicetree/bindings/clock/google,gs301-clock.yaml
 F:	Documentation/devicetree/bindings/phy/google,lga-usb-phy.yaml
 F:	Documentation/devicetree/bindings/soc/google/google,gs101-pmu-intr-gen.yaml
 F:	Documentation/devicetree/bindings/usb/google,lga-dwc3.yaml
@@ -11436,6 +11437,7 @@ F:	drivers/soc/samsung/gs101-pmu.c
 F:	drivers/phy/samsung/phy-gs101-ufs.c
 F:	drivers/usb/dwc3/dwc3-google.c
 F:	include/dt-bindings/clock/google,gs101*
+F:	include/dt-bindings/clock/google,gs301*
 K:	[gG]oogle.?[tT]ensor
 
 GPD FAN DRIVER
diff --git a/include/dt-bindings/clock/google,gs301.h b/include/dt-bindings/clock/google,gs301.h
new file mode 100644
index 000000000000..b69e32e0a8ac
--- /dev/null
+++ b/include/dt-bindings/clock/google,gs301.h
@@ -0,0 +1,479 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+/*
+ * Copyright (C) 2023 Linaro Ltd.
+ * Author: Peter Griffin <peter.griffin@linaro.org>
+ * Copyright (C) 2025-2026 Trijal Saha <trijalsaha2012@gmail.com>
+ * Copyright (C) 2026 Luka Gejak <luka.gejak@linux.dev>
+ *
+ * Device Tree binding constants for the Google gs301 and gs401 clock
+ * controllers.
+ */
+
+#ifndef _DT_BINDINGS_CLOCK_GOOGLE_GS301_H
+#define _DT_BINDINGS_CLOCK_GOOGLE_GS301_H
+
+/* CMU_TOP PLL */
+#define CLK_FOUT_LF_MIF_PLL				1
+#define CLK_FOUT_SHARED0_PLL				2
+#define CLK_FOUT_SHARED1_PLL				3
+#define CLK_FOUT_SHARED2_PLL				4
+#define CLK_FOUT_SHARED3_PLL				5
+#define CLK_FOUT_SPARE_PLL				6
+
+/* CMU_TOP MUX */
+#define CLK_MOUT_PLL_SHARED0				7
+#define CLK_MOUT_PLL_SHARED1				8
+#define CLK_MOUT_PLL_SHARED2				9
+#define CLK_MOUT_PLL_SHARED3				10
+#define CLK_MOUT_PLL_SPARE				11
+#define CLK_MOUT_CMU_AUR_AUR				12
+#define CLK_MOUT_CMU_AUR_AURCTL				13
+#define CLK_MOUT_CMU_AUR_NOC				14
+#define CLK_MOUT_CMU_BW_NOC				15
+#define CLK_MOUT_CMU_CIS_CLK0				16
+#define CLK_MOUT_CMU_CIS_CLK1				17
+#define CLK_MOUT_CMU_CIS_CLK2				18
+#define CLK_MOUT_CMU_CIS_CLK3				19
+#define CLK_MOUT_CMU_CIS_CLK4				20
+#define CLK_MOUT_CMU_CIS_CLK5				21
+#define CLK_MOUT_CMU_CIS_CLK6				22
+#define CLK_MOUT_CMU_CIS_CLK7				23
+#define CLK_MOUT_CMU_CMU_BOOST				24
+#define CLK_MOUT_CMU_CMU_BOOST_OPTION1			25
+#define CLK_MOUT_CMU_CPUCL0_BCI_SWITCH			26
+#define CLK_MOUT_CMU_CPUCL0_CPU_SWITCH			27
+#define CLK_MOUT_CMU_CPUCL0_DBG				28
+#define CLK_MOUT_CMU_CPUCL0_DSU_SWITCH			29
+#define CLK_MOUT_CMU_CPUCL1_SWITCH			30
+#define CLK_MOUT_CMU_CPUCL2_SWITCH			31
+#define CLK_MOUT_CMU_DPUB_DSIM				32
+#define CLK_MOUT_CMU_DPUB_NOC				33
+#define CLK_MOUT_CMU_DPUF0_NOC				34
+#define CLK_MOUT_CMU_DPUF1_NOC				35
+#define CLK_MOUT_CMU_EH_NOC				36
+#define CLK_MOUT_CMU_G2D_G2D				37
+#define CLK_MOUT_CMU_G2D_JPEG				38
+#define CLK_MOUT_CMU_G3D_GLB				39
+#define CLK_MOUT_CMU_G3D_NOCD				40
+#define CLK_MOUT_CMU_G3D_SWITCH				41
+#define CLK_MOUT_CMU_G3D_TRACE				42
+#define CLK_MOUT_CMU_GDC_GDC0				43
+#define CLK_MOUT_CMU_GDC_GDC1				44
+#define CLK_MOUT_CMU_GDC_LME				45
+#define CLK_MOUT_CMU_GSE_NOC				46
+#define CLK_MOUT_CMU_HSI0_DPGTC				47
+#define CLK_MOUT_CMU_HSI0_DPOSC				48
+#define CLK_MOUT_CMU_HSI0_NOC				49
+#define CLK_MOUT_CMU_HSI0_PERI				50
+#define CLK_MOUT_CMU_HSI0_USB32DRD			51
+#define CLK_MOUT_CMU_HSI0_USBDPDBG			52
+#define CLK_MOUT_CMU_HSI1_NOC				53
+#define CLK_MOUT_CMU_HSI1_PCIE				54
+#define CLK_MOUT_CMU_HSI2_MMC_CARD			55
+#define CLK_MOUT_CMU_HSI2_NOC				56
+#define CLK_MOUT_CMU_HSI2_PCIE				57
+#define CLK_MOUT_CMU_HSI2_UFS_EMBD			58
+#define CLK_MOUT_CMU_ISPFE_NOC				59
+#define CLK_MOUT_CMU_MCSC_NOC				60
+#define CLK_MOUT_CMU_MFC_MFC				61
+#define CLK_MOUT_CMU_MIF_NOCP				62
+#define CLK_MOUT_CMU_MIF_SWITCH				63
+#define CLK_MOUT_CMU_MISC_NOC				64
+#define CLK_MOUT_CMU_MISC_SC				65
+#define CLK_MOUT_CMU_NOCL0_NOC				66
+#define CLK_MOUT_CMU_NOCL1A_NOC				67
+#define CLK_MOUT_CMU_NOCL1B_NOC				68
+#define CLK_MOUT_CMU_NOCL2AA_NOC			69
+#define CLK_MOUT_CMU_NOCL2AB_NOC			70
+#define CLK_MOUT_CMU_PERIC0_IP				71
+#define CLK_MOUT_CMU_PERIC0_NOC				72
+#define CLK_MOUT_CMU_PERIC1_IP				73
+#define CLK_MOUT_CMU_PERIC1_NOC				74
+#define CLK_MOUT_CMU_RGBP_MCFP				75
+#define CLK_MOUT_CMU_RGBP_RGBP				76
+#define CLK_MOUT_CMU_TNR_ALIGN				77
+#define CLK_MOUT_CMU_TNR_MERGE				78
+#define CLK_MOUT_CMU_TOP_BOOST_OPTION1			79
+#define CLK_MOUT_CMU_TOP_CMUREF				80
+#define CLK_MOUT_CMU_TPU_NOC				81
+#define CLK_MOUT_CMU_TPU_TPU				82
+#define CLK_MOUT_CMU_TPU_TPUCTL				83
+#define CLK_MOUT_CMU_YUVP_NOC				84
+#define CLK_MOUT_CMU_CMUREF				85
+
+/* CMU_TOP dividers */
+#define CLK_DOUT_CMU_AUR_AUR				86
+#define CLK_DOUT_CMU_AUR_AURCTL				87
+#define CLK_DOUT_CMU_AUR_NOC				88
+#define CLK_DOUT_CMU_BW_NOC				89
+#define CLK_DOUT_CMU_CIS_CLK0				90
+#define CLK_DOUT_CMU_CIS_CLK1				91
+#define CLK_DOUT_CMU_CIS_CLK2				92
+#define CLK_DOUT_CMU_CIS_CLK3				93
+#define CLK_DOUT_CMU_CIS_CLK4				94
+#define CLK_DOUT_CMU_CIS_CLK5				95
+#define CLK_DOUT_CMU_CIS_CLK6				96
+#define CLK_DOUT_CMU_CIS_CLK7				97
+#define CLK_DOUT_CMU_CPUCL0_BCI_SWITCH			98
+#define CLK_DOUT_CMU_CPUCL0_CPU_SWITCH			99
+#define CLK_DOUT_CMU_CPUCL0_DBG				100
+#define CLK_DOUT_CMU_CPUCL0_DSU_SWITCH			101
+#define CLK_DOUT_CMU_CPUCL1_SWITCH			102
+#define CLK_DOUT_CMU_CPUCL2_SWITCH			103
+#define CLK_DOUT_CMU_DPUB_DSIM				104
+#define CLK_DOUT_CMU_DPUB_NOC				105
+#define CLK_DOUT_CMU_DPUF0_NOC				106
+#define CLK_DOUT_CMU_DPUF1_NOC				107
+#define CLK_DOUT_CMU_EH_NOC				108
+#define CLK_DOUT_CMU_G2D_G2D				109
+#define CLK_DOUT_CMU_G2D_JPEG				110
+#define CLK_DOUT_CMU_G3D_GLB				111
+#define CLK_DOUT_CMU_G3D_NOCD				112
+#define CLK_DOUT_CMU_G3D_SWITCH				113
+#define CLK_DOUT_CMU_G3D_TRACE				114
+#define CLK_DOUT_CMU_GDC_GDC0				115
+#define CLK_DOUT_CMU_GDC_GDC1				116
+#define CLK_DOUT_CMU_GDC_LME				117
+#define CLK_DOUT_CMU_GSE_NOC				118
+#define CLK_DOUT_CMU_HSI0_DPGTC				119
+#define CLK_DOUT_CMU_HSI0_DPOSC				120
+#define CLK_DOUT_CMU_HSI0_NOC				121
+#define CLK_DOUT_CMU_HSI0_PERI				122
+#define CLK_DOUT_CMU_HSI0_USB32DRD			123
+#define CLK_DOUT_CMU_HSI1_NOC				124
+#define CLK_DOUT_CMU_HSI1_PCIE				125
+#define CLK_DOUT_CMU_HSI2_MMC_CARD			126
+#define CLK_DOUT_CMU_HSI2_NOC				127
+#define CLK_DOUT_CMU_HSI2_PCIE				128
+#define CLK_DOUT_CMU_HSI2_UFS_EMBD			129
+#define CLK_DOUT_CMU_ISPFE_NOC				130
+#define CLK_DOUT_CMU_MCSC_NOC				131
+#define CLK_DOUT_CMU_MFC_MFC				132
+#define CLK_DOUT_CMU_MIF_NOCP				133
+#define CLK_DOUT_CMU_MISC_NOC				134
+#define CLK_DOUT_CMU_MISC_SC				135
+#define CLK_DOUT_CMU_NOCL0_NOC				136
+#define CLK_DOUT_CMU_NOCL1A_NOC				137
+#define CLK_DOUT_CMU_NOCL1B_NOC				138
+#define CLK_DOUT_CMU_NOCL2AA_NOC			139
+#define CLK_DOUT_CMU_NOCL2AB_NOC			140
+#define CLK_DOUT_CMU_PERIC0_IP				141
+#define CLK_DOUT_CMU_PERIC0_NOC				142
+#define CLK_DOUT_CMU_PERIC1_IP				143
+#define CLK_DOUT_CMU_PERIC1_NOC				144
+#define CLK_DOUT_CMU_RGBP_MCFP				145
+#define CLK_DOUT_CMU_RGBP_RGBP				146
+#define CLK_DOUT_CMU_TNR_ALIGN				147
+#define CLK_DOUT_CMU_TNR_MERGE				148
+#define CLK_DOUT_CMU_TPU_NOC				149
+#define CLK_DOUT_CMU_TPU_TPU				150
+#define CLK_DOUT_CMU_TPU_TPUCTL				151
+#define CLK_DOUT_CMU_YUVP_NOC				152
+#define CLK_DOUT_CMU_CMU_BOOST				153
+#define CLK_DOUT_CMU_CMUREF				154
+#define CLK_DOUT_CMU_SHARED0_DIV5			155
+
+/* CMU_TOP fixed factors */
+#define CLK_DOUT_CMU_SHARED0_DIV2			156
+#define CLK_DOUT_CMU_SHARED0_DIV3			157
+#define CLK_DOUT_CMU_SHARED0_DIV4			158
+#define CLK_DOUT_CMU_SHARED1_DIV2			159
+#define CLK_DOUT_CMU_SHARED1_DIV3			160
+#define CLK_DOUT_CMU_SHARED1_DIV4			161
+#define CLK_DOUT_CMU_SHARED2_DIV2			162
+#define CLK_DOUT_CMU_SHARED3_DIV2			163
+#define CLK_DOUT_CMU_HSI0_USBDPDBG			164
+#define CLK_DOUT_CMU_OTP				165
+
+/* CMU_TOP gates */
+#define CLK_GOUT_CMU_CPUCL0_BOOST			166
+#define CLK_GOUT_CMU_CPUCL1_BOOST			167
+#define CLK_GOUT_CMU_CPUCL2_BOOST			168
+#define CLK_GOUT_CMU_MIF_BOOST				169
+#define CLK_GOUT_CMU_MIF_SWITCH				170
+#define CLK_GOUT_CMU_NOCL0_BOOST			171
+#define CLK_GOUT_CMU_NOCL1A_BOOST			172
+#define CLK_GOUT_CMU_NOCL1B_BOOST			173
+#define CLK_GOUT_CMU_NOCL2AA_BOOST			174
+#define CLK_GOUT_CMU_NOCL2AB_BOOST			175
+#define CLK_GOUT_CMU_AUR_AUR				176
+#define CLK_GOUT_CMU_AUR_AURCTL				177
+#define CLK_GOUT_CMU_AUR_NOC				178
+#define CLK_GOUT_CMU_BW_NOC				179
+#define CLK_GOUT_CMU_CIS_CLK0				180
+#define CLK_GOUT_CMU_CIS_CLK1				181
+#define CLK_GOUT_CMU_CIS_CLK2				182
+#define CLK_GOUT_CMU_CIS_CLK3				183
+#define CLK_GOUT_CMU_CIS_CLK4				184
+#define CLK_GOUT_CMU_CIS_CLK5				185
+#define CLK_GOUT_CMU_CIS_CLK6				186
+#define CLK_GOUT_CMU_CIS_CLK7				187
+#define CLK_GOUT_CMU_CMU_BOOST				188
+#define CLK_GOUT_CMU_CPUCL0_BCI_SWITCH			189
+#define CLK_GOUT_CMU_CPUCL0_CPU_SWITCH			190
+#define CLK_GOUT_CMU_CPUCL0_DBG_NOC			191
+#define CLK_GOUT_CMU_CPUCL0_DSU_SWITCH			192
+#define CLK_GOUT_CMU_CPUCL1_SWITCH			193
+#define CLK_GOUT_CMU_CPUCL2_SWITCH			194
+#define CLK_GOUT_CMU_DNS_NOC				195
+#define CLK_GOUT_CMU_DPUB_DSIM				196
+#define CLK_GOUT_CMU_DPUB_NOC				197
+#define CLK_GOUT_CMU_DPUF0_NOC				198
+#define CLK_GOUT_CMU_DPUF1_NOC				199
+#define CLK_GOUT_CMU_EH_NOC				200
+#define CLK_GOUT_CMU_G2D_G2D				201
+#define CLK_GOUT_CMU_G2D_JPEG				202
+#define CLK_GOUT_CMU_G3D_GLB				203
+#define CLK_GOUT_CMU_G3D_NOCD				204
+#define CLK_GOUT_CMU_G3D_SWITCH				205
+#define CLK_GOUT_CMU_G3D_TRACE				206
+#define CLK_GOUT_CMU_GDC_GDC0				207
+#define CLK_GOUT_CMU_GDC_GDC1				208
+#define CLK_GOUT_CMU_GDC_LME				209
+#define CLK_GOUT_CMU_GSE_NOC				210
+#define CLK_GOUT_CMU_HSI0_DPGTC				211
+#define CLK_GOUT_CMU_HSI0_DPOSC				212
+#define CLK_GOUT_CMU_HSI0_NOC				213
+#define CLK_GOUT_CMU_HSI0_PERI				214
+#define CLK_GOUT_CMU_HSI0_USB32DRD			215
+#define CLK_GOUT_CMU_HSI0_USBDPDBG			216
+#define CLK_GOUT_CMU_HSI1_NOC				217
+#define CLK_GOUT_CMU_HSI1_PCIE				218
+#define CLK_GOUT_CMU_HSI2_MMCCARD			219
+#define CLK_GOUT_CMU_HSI2_NOC				220
+#define CLK_GOUT_CMU_HSI2_PCIE				221
+#define CLK_GOUT_CMU_HSI2_UFS_EMBD			222
+#define CLK_GOUT_CMU_ISPFE_NOC				223
+#define CLK_GOUT_CMU_MCSC_NOC				224
+#define CLK_GOUT_CMU_MFC_MFC				225
+#define CLK_GOUT_CMU_MIF_NOCP				226
+#define CLK_GOUT_CMU_MISC_NOC				227
+#define CLK_GOUT_CMU_MISC_SC				228
+#define CLK_GOUT_CMU_NOCL0_NOC				229
+#define CLK_GOUT_CMU_NOCL1A_NOC				230
+#define CLK_GOUT_CMU_NOCL1B_NOC				231
+#define CLK_GOUT_CMU_NOCL2AA_NOC			232
+#define CLK_GOUT_CMU_NOCL2AB_NOC			233
+#define CLK_GOUT_CMU_PERIC0_IP				234
+#define CLK_GOUT_CMU_PERIC0_NOC				235
+#define CLK_GOUT_CMU_PERIC1_IP				236
+#define CLK_GOUT_CMU_PERIC1_NOC				237
+#define CLK_GOUT_CMU_RGBP_MCFP				238
+#define CLK_GOUT_CMU_RGBP_RGBP				239
+#define CLK_GOUT_CMU_TNR_ALIGN				240
+#define CLK_GOUT_CMU_TNR_MERGE				241
+#define CLK_GOUT_CMU_TOP_CMUREF				242
+#define CLK_GOUT_CMU_TPU_NOC				243
+#define CLK_GOUT_CMU_TPU_TPU				244
+#define CLK_GOUT_CMU_TPU_TPUCTL				245
+
+/* CMU_APM */
+#define CLK_MOUT_APM_FUNC				1
+#define CLK_MOUT_APM_FUNCSRC				2
+#define CLK_DOUT_APM_BOOST				3
+#define CLK_DOUT_APM_I3C_PMIC				4
+#define CLK_DOUT_APM_NOC				5
+#define CLK_DOUT_APM_NOC_LH				6
+#define CLK_DOUT_APM_USI0_UART				7
+#define CLK_DOUT_APM_USI0_USI				8
+#define CLK_DOUT_APM_USI1_UART				9
+#define CLK_GOUT_APM_APBIF_GPIO_CUSTOM_ALIVE_PCLK	10
+#define CLK_GOUT_APM_APBIF_INTCOMB_VGPIO2APM_PCLK	11
+#define CLK_GOUT_APM_APBIF_INTCOMB_VGPIO2AP_PCLK	12
+#define CLK_GOUT_APM_APBIF_INTCOMB_VGPIO2PMU_PCLK	13
+#define CLK_GOUT_APM_APM_CMU_APM_PCLK			14
+#define CLK_GOUT_APM_APM_DMA_PCLK			15
+#define CLK_GOUT_APM_APM_I3C_PMIC_I_PCLK		16
+#define CLK_GOUT_APM_APM_I3C_PMIC_I_SCLK		17
+#define CLK_GOUT_APM_D_TZPC_APM_CUSTOM_PCLK		18
+#define CLK_GOUT_APM_GPC_APM_CUSTOM_PCLK		19
+#define CLK_GOUT_APM_LH_AXI_MI_LG_SCAN2DRAM_CD_I_CLK	20
+#define CLK_GOUT_APM_LH_AXI_MI_LP_ALIVE_CPUCL0_CD_I_CLK	21
+#define CLK_GOUT_APM_LH_AXI_MI_LP_AOC_ALIVE_CU_I_CLK	22
+#define CLK_GOUT_APM_LH_AXI_MI_P_ALIVE_CU_I_CLK		23
+#define CLK_GOUT_APM_LH_AXI_SI_LG_SCAN2DRAM_CD_I_CLK	24
+#define CLK_GOUT_APM_LH_AXI_SI_LP_ALIVE_CPUCL0_CD_I_CLK	25
+#define CLK_GOUT_APM_LH_AXI_SI_LP_AOC_ALIVE_CU_I_CLK	26
+#define CLK_GOUT_APM_LH_AXI_SI_P_ALIVE_CU_I_CLK		27
+#define CLK_GOUT_APM_MAILBOX_AOC_AURCORE0_PCLK		28
+#define CLK_GOUT_APM_MAILBOX_AOC_AURCORE1_PCLK		29
+#define CLK_GOUT_APM_MAILBOX_AOC_AURCORE2_PCLK		30
+#define CLK_GOUT_APM_MAILBOX_AOC_AURMCU_PCLK		31
+#define CLK_GOUT_APM_MAILBOX_APM_AURMCU_PCLK		32
+#define CLK_GOUT_APM_MAILBOX_APM_AUR_PCLK		33
+#define CLK_GOUT_APM_MAILBOX_AP_AOCA32_PCLK		34
+#define CLK_GOUT_APM_MAILBOX_AP_AOCF1_PCLK		35
+#define CLK_GOUT_APM_MAILBOX_AP_AOCP6_PCLK		36
+#define CLK_GOUT_APM_MAILBOX_AP_AURCORE0_PCLK		37
+#define CLK_GOUT_APM_MAILBOX_AP_AURCORE1_PCLK		38
+#define CLK_GOUT_APM_MAILBOX_AP_AURCORE2_PCLK		39
+#define CLK_GOUT_APM_MAILBOX_AP_AURMCUNS0_PCLK		40
+#define CLK_GOUT_APM_MAILBOX_AP_AURMCUNS1_PCLK		41
+#define CLK_GOUT_APM_MAILBOX_AP_AURMCUNS2_PCLK		42
+#define CLK_GOUT_APM_MAILBOX_AP_AURMCUNS3_PCLK		43
+#define CLK_GOUT_APM_MAILBOX_AP_AURMCUNS4_PCLK		44
+#define CLK_GOUT_APM_MAILBOX_AP_AURMCUTZ_PCLK		45
+#define CLK_GOUT_APM_MAILBOX_TPU_AURMCU_PCLK		46
+#define CLK_GOUT_APM_PMU_ACLK				47
+#define CLK_GOUT_APM_CLK_APM_GREBE_DBGCORE_CLK		48
+#define CLK_GOUT_APM_CLK_APM_GREBE_CLK			49
+#define CLK_GOUT_APM_CLK_APM_I3C_PMIC_CLK		50
+#define CLK_GOUT_APM_SR_CLK_APM_NOC_CLK			51
+#define CLK_GOUT_APM_SR_CLK_APM_NOC_LH_CLK		52
+#define CLK_GOUT_APM_SLH_AXI_MI_LP_AOC_ALIVE_I_CLK	53
+#define CLK_GOUT_APM_SLH_AXI_MI_P_ALIVE_I_CLK		54
+#define CLK_GOUT_APM_SLH_AXI_SI_LG_SCAN2DRAM_I_CLK	55
+#define CLK_GOUT_APM_SLH_AXI_SI_LP_ALIVE_CPUCL0_I_CLK	56
+#define CLK_GOUT_APM_SYSMMU_S0_ALIVE_CLK		57
+#define CLK_GOUT_APM_SYSREG_APM_CUSTOM_PCLK		58
+#define CLK_GOUT_APM_XIU_D_ALIVE_ACLK			59
+#define CLK_GOUT_CMU_BOOST_OPTION1			60
+#define CLK_GOUT_NOCL0_BOOST_OPTION1			61
+#define CLK_GOUT_NOCL1B_BOOST_OPTION1			62
+#define CLK_GOUT_APM_FUNC				63
+#define CLK_GOUT_APM_APBIF_GPIO_ALIVE_PCLK		64
+#define CLK_GOUT_APM_APBIF_GPIO_FAR_ALIVE_PCLK		65
+#define CLK_GOUT_APM_APBIF_PMU_ALIVE_PCLK		66
+#define CLK_GOUT_APM_APM_USI0_UART_IPCLK		67
+#define CLK_GOUT_APM_APM_USI0_UART_PCLK			68
+#define CLK_GOUT_APM_APM_USI0_USI_IPCLK			69
+#define CLK_GOUT_APM_APM_USI0_USI_PCLK			70
+#define CLK_GOUT_APM_APM_USI1_UART_INT_IPCLK		71
+#define CLK_GOUT_APM_APM_USI1_UART_INT_PCLK		72
+#define CLK_GOUT_APM_D_TZPC_APM_PCLK			73
+#define CLK_GOUT_APM_GPC_APM_PCLK			74
+#define CLK_GOUT_APM_GREBEINTEGRATION_HCLK		75
+#define CLK_GOUT_APM_INTMEM_ACLK			76
+#define CLK_GOUT_APM_INTMEM_PCLK			77
+#define CLK_GOUT_APM_LH_AXI_MI_IG_SWD_I_CLK		78
+#define CLK_GOUT_APM_LH_AXI_SI_D_ALIVE_I_CLK		79
+#define CLK_GOUT_APM_MAILBOX_APM_AOC_PCLK		80
+#define CLK_GOUT_APM_MAILBOX_APM_AP_PCLK		81
+#define CLK_GOUT_APM_MAILBOX_APM_GSA_PCLK		82
+#define CLK_GOUT_APM_MAILBOX_APM_SWD_PCLK		83
+#define CLK_GOUT_APM_MAILBOX_APM_TPU_PCLK		84
+#define CLK_GOUT_APM_MAILBOX_AP_DBGCORE_PCLK		85
+#define CLK_GOUT_APM_PMU_INTR_GEN_PCLK			86
+#define CLK_GOUT_APM_ROM_CRC32_HOST_ACLK		87
+#define CLK_GOUT_APM_ROM_CRC32_HOST_PCLK		88
+#define CLK_GOUT_APM_CLK_APM_NOC_CLK			89
+#define CLK_GOUT_APM_SR_CLK_APM_USI0_UART_CLK		90
+#define CLK_GOUT_APM_SR_CLK_APM_USI0_USI_CLK		91
+#define CLK_GOUT_APM_SR_CLK_APM_USI1_UART_INT_CLK	92
+#define CLK_GOUT_APM_RTC_PCLK				93
+#define CLK_GOUT_APM_SSMT_D_ALIVE_ACLK			94
+#define CLK_GOUT_APM_SSMT_D_ALIVE_PCLK			95
+#define CLK_GOUT_APM_SSMT_LP_ALIVE_CPUCL0_ACLK		96
+#define CLK_GOUT_APM_SSMT_LP_ALIVE_CPUCL0_PCLK		97
+#define CLK_GOUT_APM_SS_DBGCORE_SS_DBGCORE_HCLK		98
+#define CLK_GOUT_APM_SYSMMU_S0_PMMU0_ALIVE_CLK		99
+#define CLK_GOUT_APM_SYSREG_APM_PCLK			100
+#define CLK_GOUT_APM_TRTC_PCLK				101
+#define CLK_GOUT_APM_WDT_APM_PCLK			102
+#define CLK_GOUT_APM_XIU_DP_ALIVE_ACLK			103
+#define CLK_APM_PLL_DIV2_APM				104
+#define CLK_APM_PLL_DIV4_APM				105
+#define CLK_APM_PLL_DIV8_APM				106
+#define CLK_APM_PLL_DIV16_APM				107
+
+/* CMU_MISC */
+#define CLK_MOUT_MISC_NOC_USER				1
+#define CLK_MOUT_MISC_SC_USER				2
+#define CLK_DOUT_MISC_GIC				3
+#define CLK_DOUT_MISC_GIC_LH				4
+#define CLK_DOUT_MISC_NOCP				5
+#define CLK_DOUT_MISC_NOCP_LH				6
+#define CLK_GOUT_MISC_BLK_MISC_FRC_OTP_DESERIAL_I_CLK	7
+#define CLK_GOUT_MISC_LH_AST_MI_L_ICC_CLUSTER0_GIC_I_CLK	8
+#define CLK_GOUT_MISC_LH_AST_MI_L_IRI_GIC_CLUSTER0_CD_I_CLK	9
+#define CLK_GOUT_MISC_LH_AST_SI_L_ICC_CLUSTER0_GIC_CU_I_CLK	10
+#define CLK_GOUT_MISC_LH_AST_SI_L_IRI_GIC_CLUSTER0_I_CLK	11
+#define CLK_GOUT_MISC_LH_AXI_SI_P_MISC_CU_I_CLK		12
+#define CLK_GOUT_MISC_LH_AXI_SI_P_MISC_GIC_CU_I_CLK	13
+#define CLK_GOUT_MISC_MCT_SUB_PCLK			14
+#define CLK_GOUT_MISC_MCT_V41_I_PCLK			15
+#define CLK_GOUT_MISC_MISC_CMU_MISC_PCLK		16
+#define CLK_GOUT_MISC_OTP_CON_BIRA_I_OSCCLK		17
+#define CLK_GOUT_MISC_OTP_CON_BISR_I_OSCCLK		18
+#define CLK_GOUT_MISC_OTP_CON_BISR_PCLK			19
+#define CLK_GOUT_MISC_OTP_CON_TOP_I_OSCCLK		20
+#define CLK_GOUT_MISC_PDMA1_ACLK			21
+#define CLK_GOUT_MISC_QE_PDMA1_ACLK			22
+#define CLK_GOUT_MISC_QE_PDMA1_PCLK			23
+#define CLK_GOUT_MISC_QE_SPDMA1_ACLK			24
+#define CLK_GOUT_MISC_QE_SPDMA1_PCLK			25
+#define CLK_GOUT_MISC_CLK_MISC_OSCCLK_CLK		26
+#define CLK_GOUT_MISC_SR_CLK_MISC_GIC_CLK		27
+#define CLK_GOUT_MISC_SR_CLK_MISC_GIC_LH_CLK		28
+#define CLK_GOUT_MISC_SR_CLK_MISC_NOCD_CLK		29
+#define CLK_GOUT_MISC_SR_CLK_MISC_NOCP_CLK		30
+#define CLK_GOUT_MISC_SR_CLK_MISC_NOCP_LH_CLK		31
+#define CLK_GOUT_MISC_SR_CLK_MISC_OSCCLK_CLK		32
+#define CLK_GOUT_MISC_SR_CLK_MISC_SC_CLK		33
+#define CLK_GOUT_MISC_SC_I_ACLK				34
+#define CLK_GOUT_MISC_SLH_AXI_MI_P_MISC_GIC_I_CLK	35
+#define CLK_GOUT_MISC_SLH_AXI_MI_P_MISC_I_CLK		36
+#define CLK_GOUT_MISC_SPDMA1_ACLK			37
+#define CLK_GOUT_MISC_SSMT_PDMA1_ACLK			38
+#define CLK_GOUT_MISC_SSMT_PDMA1_PCLK			39
+#define CLK_GOUT_MISC_SSMT_SPDMA1_ACLK			40
+#define CLK_GOUT_MISC_SSMT_SPDMA1_PCLK			41
+#define CLK_GOUT_MISC_SYSMMU_S0_MISC_CLK		42
+#define CLK_GOUT_MISC_XIU_D1_MISC_ACLK			43
+#define CLK_GOUT_MISC_AD_APB_DIT_PCLKM			44
+#define CLK_GOUT_MISC_AD_APB_PUF_PCLKM			45
+#define CLK_GOUT_MISC_DIT_ICLKL2A			46
+#define CLK_GOUT_MISC_D_TZPC_MISC_PCLK			47
+#define CLK_GOUT_MISC_GIC_GICCLK			48
+#define CLK_GOUT_MISC_GPC_MISC_PCLK			49
+#define CLK_GOUT_MISC_LH_ACEL_SI_D_MISC_I_CLK		50
+#define CLK_GOUT_MISC_LH_AST_MI_L_ICC_CLUSTER0_GIC_CU_I_CLK	51
+#define CLK_GOUT_MISC_LH_AST_SI_L_IRI_GIC_CLUSTER0_CD_I_CLK	52
+#define CLK_GOUT_MISC_LH_AXI_MI_ID_SC_I_CLK		53
+#define CLK_GOUT_MISC_LH_AXI_MI_P_MISC_CU_I_CLK		54
+#define CLK_GOUT_MISC_LH_AXI_MI_P_MISC_GIC_CU_I_CLK	55
+#define CLK_GOUT_MISC_LH_AXI_SI_ID_SC_I_CLK		56
+#define CLK_GOUT_MISC_MCT_PCLK				57
+#define CLK_GOUT_MISC_OTP_CON_BIRA_PCLK			58
+#define CLK_GOUT_MISC_OTP_CON_TOP_PCLK			59
+#define CLK_GOUT_MISC_PDMA0_ACLK			60
+#define CLK_GOUT_MISC_PPMU_MISC_ACLK			61
+#define CLK_GOUT_MISC_PPMU_MISC_PCLK			62
+#define CLK_GOUT_MISC_PUF_I_CLK				63
+#define CLK_GOUT_MISC_QE_DIT_ACLK			64
+#define CLK_GOUT_MISC_QE_DIT_PCLK			65
+#define CLK_GOUT_MISC_QE_PDMA0_ACLK			66
+#define CLK_GOUT_MISC_QE_PDMA0_PCLK			67
+#define CLK_GOUT_MISC_QE_RTIC_ACLK			68
+#define CLK_GOUT_MISC_QE_RTIC_PCLK			69
+#define CLK_GOUT_MISC_QE_SC_ACLK			70
+#define CLK_GOUT_MISC_QE_SC_PCLK			71
+#define CLK_GOUT_MISC_QE_SPDMA0_ACLK			72
+#define CLK_GOUT_MISC_QE_SPDMA0_PCLK			73
+#define CLK_GOUT_MISC_CLK_MISC_GIC_CLK			74
+#define CLK_GOUT_MISC_CLK_MISC_NOCD_CLK			75
+#define CLK_GOUT_MISC_CLK_MISC_NOCP_CLK			76
+#define CLK_GOUT_MISC_CLK_MISC_SC_CLK			77
+#define CLK_GOUT_MISC_RTIC_I_ACLK			78
+#define CLK_GOUT_MISC_RTIC_I_PCLK			79
+#define CLK_GOUT_MISC_SC_I_PCLK				80
+#define CLK_GOUT_MISC_SPDMA0_ACLK			81
+#define CLK_GOUT_MISC_SSMT_DIT_ACLK			82
+#define CLK_GOUT_MISC_SSMT_DIT_PCLK			83
+#define CLK_GOUT_MISC_SSMT_PDMA0_ACLK			84
+#define CLK_GOUT_MISC_SSMT_PDMA0_PCLK			85
+#define CLK_GOUT_MISC_SSMT_RTIC_ACLK			86
+#define CLK_GOUT_MISC_SSMT_RTIC_PCLK			87
+#define CLK_GOUT_MISC_SSMT_SC_ACLK			88
+#define CLK_GOUT_MISC_SSMT_SC_PCLK			89
+#define CLK_GOUT_MISC_SSMT_SPDMA0_ACLK			90
+#define CLK_GOUT_MISC_SSMT_SPDMA0_PCLK			91
+#define CLK_GOUT_MISC_SYSMMU_S0_PMMU0_MISC_CLK		92
+#define CLK_GOUT_MISC_SYSREG_MISC_PCLK			93
+#define CLK_GOUT_MISC_TMU_SUB_PCLK			94
+#define CLK_GOUT_MISC_TMU_TOP_PCLK			95
+#define CLK_GOUT_MISC_WDT_CLUSTER0_PCLK			96
+#define CLK_GOUT_MISC_WDT_CLUSTER1_PCLK			97
+#define CLK_GOUT_MISC_XIU_D0_MISC_ACLK			98
+
+#endif /* _DT_BINDINGS_CLOCK_GOOGLE_GS301_H */
-- 
2.98.0

