Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=92.121.32.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796620348;
	b=fcIOmkD0Vh929lsUFNGGCTI5DzKQ6B4Che+5NtR4zfxqDOy3u4nQytCKztabpZXQjVjz
	 ELk0s0aIYNtOxA5TVYdFLy50eQHCw5WLo6GkVXFwRNvyXI+Y6YKakKnp99QVS4LhmEpDl
	 f0nkrJHl9dm+P4THOook4SxxstE3g9Ms9o4sy1kPOEOYZ839q3yuhtDHLzkoA1WaeafA0
	 arcN48wE0kbJRQOvmlgT355NvSBCbbbnLDA/n4D3s/YVkoVlH1G69ou2M7D/9Wl9R375o
	 +gzzNBaCAYHIHHTexSveUYMa/2OYPR7N56UbkfPwIcrQKNH11BpWV342ultUC9MkGOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796620348;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:DKIM-Filter:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=5xFscXCw/AEN9OQ7UP400nphx5dt+oy93Ov8l6Dzw/I=;
	b=a1OlM7nffWH2MVQW53l7Ck0zDzAJjFlVXyMLg8hv2/c6dVoS+ZzT0XzTJiTNpRORSAG5
	 IGX/L95rLlIn0NbR+f4UYCzFmhKYHB3PU59lldyj95RfICm4bKgdblmMGYbzUu1dIb8K6
	 lEa01ZbrB2gCcPVDM7kqPLoWv76sAyQZFcMIVJ2zTXndeDwDqjO98rGIPDWFZSr3KYTwb
	 8NSWNgo4G4qERPnaVyttemRmVPhFWbPXyaXzXNDK3HWTKy+DkuatcCDk9Su8sr9JYyxp7
	 ZYSh5vAa9T5HURzBqIBzGUoJ2WMI/5XxeBIs9Ps/u4dmHGIB9QdWgylhE0ykKMpeHJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=AAOBIbA0;
	arc=none smtp.remote-ip=92.121.32.55
Received: from inva130.nxp.com (inva130.nxp.com [92.121.32.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 313BF606A321;
	Mon,  7 Dec 2026 05:12:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 313BF606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=AAOBIbA0
Received: from localhost (localhost [127.0.0.1])
	by inva130.nxp.com (Postfix) with ESMTP id E4F3B60000B3;
	Mon,  7 Dec 2026 06:12:20 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva130.nxp.com ([127.0.0.1])
 by localhost (inva130.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZzOTl-IQ5DAe; Mon,  7 Dec 2026 06:12:20 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
	by inva130.nxp.com (Postfix) with ESMTP id C96BF60000AE;
	Mon,  7 Dec 2026 06:12:19 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva130.nxp.com C96BF60000AE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
	s=nselector2; t=1796620340;
	bh=5xFscXCw/AEN9OQ7UP400nphx5dt+oy93Ov8l6Dzw/I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=AAOBIbA0nu9sooojKaS6NqSvIiyEFvjoA0q1K3NEXkVOoEsomcBdksixdgjTZ8VgP
	 7IBbCa6nzjietEkEO1fMwKKi2f5n/Y3gMmFS5sZCRLdth4kxtgOzLwphkt1F4zmLxj
	 QtnrVTqMMWayYUQg3y8pJb5v019iORiT9TETPc9uSgAGKrtO/UCvsZ8zigTqKeKERW
	 OWg+2ryr5kwphU1aUEW7RlT3Uvpb6/afwHGKuot4+r4pkzR5Dk3w7B2099fI0FHfx9
	 mILdcWAfvjBoj99yOx2wIZvysr3KvJnbCHg8qJBVjVSSkncxVx52rRz7WeWgr8+oFq
	 y+H5qhtjRWjHw==
Received: from lsv031125.swis.in-blr01.nxp.com (lsv031125.swis.in-blr01.nxp.com [10.12.177.172])
	by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id 8B4D51800226;
	Mon,  7 Dec 2026 13:12:16 +0800 (+08)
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
Subject: [PATCH v8 1/4] dt-bindings: rtc: Add NXP PCF8525 RTC
Date: Mon,  7 Dec 2026 10:42:06 +0530
Message-Id: <20261207051209.1600357-2-shivprakash.gupta@nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207051209.1600357-1-shivprakash.gupta@nxp.com>
References: <20261207051209.1600357-1-shivprakash.gupta@nxp.com>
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

Add a Devicetree binding for the NXP PCF8525 I2C RTC. Describe the
optional INTA interrupt used for RTC alarm and timestamp events, and
the INTB interrupt used by the watchdog.

Add a property to select the temperature-compensation crystal model.

Signed-off-by: Lakshay Piplani <lakshay.piplani@nxp.com>
Signed-off-by: Shiv Prakash Gupta <shivprakash.gupta@nxp.com>
---
 .../devicetree/bindings/rtc/nxp,pcf8525.yaml  | 82 +++++++++++++++++++
 1 file changed, 82 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/rtc/nxp,pcf8525.yaml

diff --git a/Documentation/devicetree/bindings/rtc/nxp,pcf8525.yaml b/Documentation/devicetree/bindings/rtc/nxp,pcf8525.yaml
new file mode 100644
index 000000000000..3c254d3ed74e
--- /dev/null
+++ b/Documentation/devicetree/bindings/rtc/nxp,pcf8525.yaml
@@ -0,0 +1,82 @@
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
+    minItems: 1
+    items:
+      - enum: [inta, intb]
+      - const: intb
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
+required:
+  - compatible
+  - reg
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
+unevaluatedProperties: false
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

