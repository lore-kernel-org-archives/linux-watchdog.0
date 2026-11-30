Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=92.121.34.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796016533;
	b=jkNqWTXaVMLWJVH4m7IhR58qOcQgrGLfk2O67VE7uJP+CAQnZWoV/4nkoGh2GuMfC6DX
	 njAmVpN4mlQNCGyxK2qgfj80BfuGUDjFKsOnr7hirmU4CYEw00IbOjlO9NdI4voXuZ5yk
	 ym0GnW4Q47aYWOexyJOyiUAQ0bIpaAIYbVt1Z+DuoKLNLBdcrP1Psmd5tjP6929s1pEbE
	 pEoPPn9Lg615z0deZr953uWySYIlWlm9nuHNkPVi7kToYWXE9oznosu6UX9QjtG40nbzs
	 R4bkGrBmEbY1+RHIFhPi3awEchn9KIYAvyofpkQVLHOXt3AplbuXvR4VhgXQ6mdqjbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796016533;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Virus-Scanned;
	bh=EAoCZsUZdpVA7P71lPyRp8smhUxNn/JcmuoaGK4VCcc=;
	b=P51hsZY7dVym3L/fcPFk+YjnW1uRbXgUrtQtku6bIB/vjQAmsrLyAFTOOSkLZqAMJHFC
	 LVpnfsJfFOODfDIxH/LbdIXs7jzYZyACqa1b5ixpC51pbGBCDyvyf7kgkARZnFzk1zXXa
	 WSo8DjfGX93mmat+2wPH0h0reXA3hW+fbp9hKBEJyKKCQFuO8vH0cJe3idP06fsx8JkkW
	 zTbamwPrKR3wgDSd38/HP2Rh6NiP27mNNmS0oDSUb26rTMlF3qbLI5ZYWqtXkrByqtS3X
	 +eZJd7xdmegFH2GbjTZSRsPPVWtxwr9wwyYBHjlyT9+yJyv6lRESJ2SG27zE8+dUAKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	arc=none smtp.remote-ip=92.121.34.21
Received: from inva021.nxp.com (inva021.nxp.com [92.121.34.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30490606A32F;
	Mon, 30 Nov 2026 05:28:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30490606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Received: from inva021.nxp.com (localhost [127.0.0.1])
	by inva021.eu-rdc02.nxp.com (Postfix) with ESMTP id 19E67200005;
	Mon, 30 Nov 2026 06:28:46 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
	by inva021.eu-rdc02.nxp.com (Postfix) with ESMTP id D9240200002;
	Mon, 30 Nov 2026 06:28:45 +0100 (CET)
Received: from lsv031125.swis.in-blr01.nxp.com (lsv031125.swis.in-blr01.nxp.com [10.12.177.172])
	by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id B2A7318000B1;
	Mon, 30 Nov 2026 13:28:42 +0800 (+08)
From: Shiv Prakash Gupta <shivprakash.gupta@nxp.com>
To: linux-kernel@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-watchdog@vger.kernel.org,
	devicetree@vger.kernel.org,
	alexandre.belloni@bootlin.com,
	krzk+dt@kernel.org,
	robh@kernel.org,
	conor+dt@kernel.org,
	linux@roeck-us.net,
	wim@linux-watchdog.org
Cc: vikash.bansal@nxp.com,
	priyanka.jain@nxp.com,
	lakshay.piplani@nxp.com,
	Shiv Prakash Gupta <shivprakash.gupta@nxp.com>
Subject: [PATCH v7 1/4] dt-bindings: rtc: Add NXP PCF8525 RTC
Date: Mon, 30 Nov 2026 10:58:20 +0530
Message-Id: <20261130052823.3758338-2-shivprakash.gupta@nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130052823.3758338-1-shivprakash.gupta@nxp.com>
References: <20261130052823.3758338-1-shivprakash.gupta@nxp.com>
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
X-Virus-Scanned: ClamAV using ClamSMTP

Add a Devicetree binding for the NXP PCF8525 I2C RTC. Describe the
optional INTA interrupt used for RTC alarm and timestamp events, and
the INTB interrupt used by the watchdog.

Add a property to select the temperature-compensation crystal model.
Also allow the common start-year and wakeup-source properties.

Signed-off-by: Lakshay Piplani <lakshay.piplani@nxp.com>
Signed-off-by: Shiv Prakash Gupta <shivprakash.gupta@nxp.com>
---
 .../devicetree/bindings/rtc/nxp,pcf8525.yaml  | 88 +++++++++++++++++++
 1 file changed, 88 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/rtc/nxp,pcf8525.yaml

diff --git a/Documentation/devicetree/bindings/rtc/nxp,pcf8525.yaml b/Documentation/devicetree/bindings/rtc/nxp,pcf8525.yaml
new file mode 100644
index 000000000000..a2fe4c2d36a1
--- /dev/null
+++ b/Documentation/devicetree/bindings/rtc/nxp,pcf8525.yaml
@@ -0,0 +1,88 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/rtc/nxp,pcf8525.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: NXP PCF8525 Real Time Clock
+
+description:
+  The PCF8525 is an I2C real-time clock with alarm, timestamp, watchdog,
+  backup battery switch-over, and temperature compensation for an external
+  32.768 kHz crystal.
+
+allOf:
+  - $ref: rtc.yaml#
+  - if:
+      required:
+        - wakeup-source
+        - interrupt-names
+    then:
+      properties:
+        interrupt-names:
+          contains:
+            const: inta
+
+maintainers:
+  - Lakshay Piplani <lakshay.piplani@nxp.com>
+  - Shiv Prakash Gupta <shivprakash.gupta@nxp.com>
+
+properties:
+  compatible:
+    enum:
+      - nxp,pcf8525
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    minItems: 1
+    maxItems: 2
+    description:
+      One interrupt may be INTA or INTB as identified by interrupt-names.
+      When both outputs are connected, INTA is followed by INTB.
+
+  interrupt-names:
+    oneOf:
+      - items:
+          - enum: [inta, intb]
+      - items:
+          - const: inta
+          - const: intb
+
+  nxp,xtal-type:
+    $ref: /schemas/types.yaml#/definitions/uint32
+    description:
+      Crystal model used by the temperature compensation engine.
+      Value 1 selects -0.035 ppm/degC^2 and value 2 selects
+      -0.04 ppm/degC^2.
+    enum: [1, 2]
+    default: 1
+
+  start-year: true
+
+  wakeup-source: true
+
+required:
+  - compatible
+  - reg
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/irq.h>
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        rtc@51 {
+            compatible = "nxp,pcf8525";
+            reg = <0x51>;
+            interrupt-parent = <&gpio2>;
+            interrupts = <2 IRQ_TYPE_LEVEL_LOW>,
+                          <3 IRQ_TYPE_LEVEL_LOW>;
+            interrupt-names = "inta", "intb";
+            nxp,xtal-type = <2>;
+        };
+    };
-- 
2.34.1

