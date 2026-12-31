Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=92.121.32.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798705391;
	b=ATBUK542/NAsAjWQZgzLyVA9LrIEoEFzgsjWTaVK+FLltADgBmvv/NPaWdz7644WE320
	 H0Vh4VX0+5rZ41Nf3JJNNVsyCU2NE0QRQnGJVjlo1V2NoJUHlGib4Hb5kdhZHE+Jy1NGp
	 6oqIHNwCrscXqriaRqSfM/kg0vSQDLbW4r3SLnfq822WW+vDiB87U5sR2HDKGdGOIXLmz
	 gNs6KEtOYdDyf0yFAJkF+Yg4JWRsu18I6hMQv8+Ok06VqTJy5EdqmVXy0CS+59DYQuY6q
	 1yqkrmNsqsNqlQZQbSJBXuW4Y08Aas++PXfziP53iOngg72CEWMM3Kg5OpG15EuFg0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798705391;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:DKIM-Filter:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=jUKmWt9IzGqtsKgEl96WYCwxm+JTMFKGDs7CqTlL5kw=;
	b=pct9KiBxtnqCxAYqqwP80cs5DqeYf4JZqT1nkMN+3nXyQGHmxDziAUOA0aAvj714Ba3t
	 b8n4JPfKZQhuFO5pojm1DlFSRZPucVQuuzU1sPBWZa6Y2bciYOhncrdeJ4xNDf9P3wtnH
	 1BR3NZWxj4syXoNuwTXLZav4WJGn6UST77UtZcHE0gO3Qb04nxwwJ111Ibz7ZPaTjbyoa
	 28ckt2RucOjLFXV2mjlfb9qZZaZ2bmPI0jzSNPkickQqj8f/fjjzGZGTAhhxtLu81nwZP
	 GyPCVG6TV9exeKHayDTzyZzW/haV2LT/u3OsCAdjM3CKT/Dml89nZByDTeIOjof74dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b="tLtfzV9/";
	arc=none smtp.remote-ip=92.121.32.55
Received: from inva130.nxp.com (inva130.nxp.com [92.121.32.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7983C60A2611;
	Thu, 31 Dec 2026 08:23:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7983C60A2611
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=tLtfzV9/
Received: from localhost (localhost [127.0.0.1])
	by inva130.nxp.com (Postfix) with ESMTP id 878DB600009E;
	Thu, 31 Dec 2026 09:23:03 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva130.nxp.com ([127.0.0.1])
 by localhost (inva130.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NfwvvFMdaa57; Thu, 31 Dec 2026 09:22:58 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
	by inva130.nxp.com (Postfix) with ESMTP id D9C8B600008D;
	Thu, 31 Dec 2026 09:22:57 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva130.nxp.com D9C8B600008D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
	s=nselector2; t=1798705378;
	bh=jUKmWt9IzGqtsKgEl96WYCwxm+JTMFKGDs7CqTlL5kw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=tLtfzV9/6r+CoYdjuVfwYEC8CCl4UrktcgpRPhNBcFK1hgbKFdpvUkXxBMde90QUb
	 /4I1gYtxUjtzLkuhY5RFDl2wC/0OoXgLs7J3D2PRZy19/C6gm10QC4h83DGqkLJb+I
	 vGj+YQlLcSFbFqHFchVbaCIcZ6qR4qQd8oP8fzHQuxfBqxmLofjTS6kofv5G46ejz9
	 rDooiQ40i2HxlAQ6mzBLlKvBOyYADgPZHQtgLPV+8UtSRnEPx7cHEINSSW9/xzU4Iu
	 BnzQUF5BgkCKt/Kh5vUdzV7xW+eHjzReCFATaBKNmmUYo8nlBg53MYHyBIphD5/cok
	 siSGbbd32FZaw==
Received: from lsv031125.swis.in-blr01.nxp.com (lsv031125.swis.in-blr01.nxp.com [10.12.177.172])
	by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id A6DB318000BE;
	Thu, 31 Dec 2026 16:22:54 +0800 (+08)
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
Subject: [PATCH v10 1/4] dt-bindings: rtc: Add NXP PCF8525 RTC
Date: Thu, 31 Dec 2026 13:52:44 +0530
Message-Id: <20261231082247.1969688-2-shivprakash.gupta@nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261231082247.1969688-1-shivprakash.gupta@nxp.com>
References: <20261231082247.1969688-1-shivprakash.gupta@nxp.com>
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

Add properties to select the temperature-compensation crystal model
and the initial watchdog timeout.

Signed-off-by: Lakshay Piplani <lakshay.piplani@nxp.com>
Signed-off-by: Shiv Prakash Gupta <shivprakash.gupta@nxp.com>
---
 .../devicetree/bindings/rtc/nxp,pcf8525.yaml  | 96 +++++++++++++++++++
 MAINTAINERS                                   |  7 ++
 2 files changed, 103 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/rtc/nxp,pcf8525.yaml

diff --git a/Documentation/devicetree/bindings/rtc/nxp,pcf8525.yaml b/Documentation/devicetree/bindings/rtc/nxp,pcf8525.yaml
new file mode 100644
index 000000000000..5be27c13a5cc
--- /dev/null
+++ b/Documentation/devicetree/bindings/rtc/nxp,pcf8525.yaml
@@ -0,0 +1,96 @@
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
+  timeout-sec:
+    description:
+      Initial watchdog timeout in seconds, with 4-second resolution.
+    minimum: 4
+    maximum: 1016
+    default: 60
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
+dependencies:
+  interrupts: [interrupt-names]
+  interrupts-extended: [interrupt-names]
+
+allOf:
+  - $ref: rtc.yaml#
+  - if:
+      properties:
+        interrupt-names:
+          maxItems: 1
+    then:
+      properties:
+        interrupts:
+          maxItems: 1
+    else:
+      properties:
+        interrupts:
+          minItems: 2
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
diff --git a/MAINTAINERS b/MAINTAINERS
index 0382e6e5f600..276440289d84 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -20306,6 +20306,13 @@ L:	linux-i3c@lists.infradead.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/i3c/nxp,p3h2840.yaml
 
+NXP PCF8525 RTC DRIVER
+M:	Shiv Prakash Gupta <shivprakash.gupta@nxp.com>
+M:	Lakshay Piplani <lakshay.piplani@nxp.com>
+L:	linux-rtc@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/rtc/nxp,pcf8525.yaml
+
 NXP PF5300/PF5301/PF5302 PMIC REGULATOR DEVICE DRIVER
 M:	Woodrow Douglass <wdouglass@carnegierobotics.com>
 S:	Maintained
-- 
2.34.1

