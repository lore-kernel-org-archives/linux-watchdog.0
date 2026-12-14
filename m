Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=92.121.32.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244888;
	b=nq3R661sdAE5PkpSR44KHKIacuHn+gTa/aq4XbRbSOdY20IQ0OaOqwQAIccEFppRSZQf
	 QCpqHLFo0jjqmIiydCPgIHaHldae5jrHu/eSutMXYvTFpnA3Ga2zDaygs/8NbTzQq72Se
	 V2rklhaH7liHqVRViqghuMqmbl1qGxObiXedazbzrr5kfNpHr0pl4Vn/R4eQWMHiLRlwx
	 DoXMBb9rJHVIbwtH5vjud8AFkjxmxwl6nuzdLXSwhFy3v9Y0AY8b1TAlQE/m2sHy38MSF
	 uco083YxeU8izOGZawglH67KZB+RPyo4Fr4zm5QC/8gaWKS8m8UPEwGb/5IjwB+O3sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244888;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:DKIM-Filter:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=2wdoI9ypPdeeDx12y5PEYr2J1yl01pKxqp8NR8yv0VM=;
	b=UsouYuumFWhZuO9Y53rBYp6nz1dgZR0qGxZMxQVSQo3RXpAQuYDSLD8nMQHW6QIZtOwn
	 RHhji3R2pqTBUuXBoX4B/+J81SCdfcjUrXuHDbnN25fYO7F4StN5QP/UZiWDC7xgRkKLv
	 coxMer7y/cQT0JgMkomRro+H2etqg8HQjh/EB4X0wX3jxCNlYlmD6SraVQbvwWSSvdXt6
	 SysJ8MsK/fWaWPwuY/hwBlterN7ImmPU0GwcORUvjdnlgcM257Bhxt4kMeUOGqXyFH7by
	 PhMhkpytLPqYbJ3/liY76ubviF7aPjzUUTTJs/CvrYIYXRVwaZToRKipUdBBdriYvmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=J2U0MRMn;
	arc=none smtp.remote-ip=92.121.32.55
Received: from inva130.nxp.com (inva130.nxp.com [92.121.32.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B29C606A697;
	Mon, 14 Dec 2026 10:41:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B29C606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=J2U0MRMn
Received: from localhost (localhost [127.0.0.1])
	by inva130.nxp.com (Postfix) with ESMTP id 70522600009B;
	Mon, 14 Dec 2026 11:41:26 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva130.nxp.com ([127.0.0.1])
 by localhost (inva130.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id K9Lro__o1Bv9; Mon, 14 Dec 2026 11:41:25 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
	by inva130.nxp.com (Postfix) with ESMTP id 063B660000BB;
	Mon, 14 Dec 2026 11:41:25 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva130.nxp.com 063B660000BB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
	s=nselector2; t=1797244885;
	bh=2wdoI9ypPdeeDx12y5PEYr2J1yl01pKxqp8NR8yv0VM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=J2U0MRMn/V0CMdAXi+p2zSOlduJfTb0yIQ3iZsPgI+DyFgSS+9t1bCTTYm2Z/JsBA
	 g1AZ1f8Jf+FPV9IMHXZ2gWKKEJzdWQlu6GgLo+icBFQR1hy/dpBc5IqosyHLZmnkJl
	 5fBu6bHPIv0C8qaHFhhMwwUHrMvYqni77844ac36uuLI3KAvwTNDf42o+IG5qx3bVc
	 DSz4zw5/Rv9cmh/pfMCtZGNn2KzXobYSR/Boj1KukxvZz9tgFaUtmj0AZOtGejbUWO
	 oZaFod9bbhJPVni9fP2Iv/sJDKFzMqr1riaLJ+EsavOVRI7OP2gaooH2reH9NKIKWA
	 dBBZzoILwf7JA==
Received: from lsv031125.swis.in-blr01.nxp.com (lsv031125.swis.in-blr01.nxp.com [10.12.177.172])
	by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id B997D18000AD;
	Mon, 14 Dec 2026 18:41:21 +0800 (+08)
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
Subject: [PATCH v9 1/4] dt-bindings: rtc: Add NXP PCF8525 RTC
Date: Mon, 14 Dec 2026 16:11:13 +0530
Message-Id: <20261214104116.8216-2-shivprakash.gupta@nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261214104116.8216-1-shivprakash.gupta@nxp.com>
References: <20261214104116.8216-1-shivprakash.gupta@nxp.com>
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
 .../devicetree/bindings/rtc/nxp,pcf8525.yaml  | 80 +++++++++++++++++++
 1 file changed, 80 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/rtc/nxp,pcf8525.yaml

diff --git a/Documentation/devicetree/bindings/rtc/nxp,pcf8525.yaml b/Documentation/devicetree/bindings/rtc/nxp,pcf8525.yaml
new file mode 100644
index 000000000000..bb8b6862cb9a
--- /dev/null
+++ b/Documentation/devicetree/bindings/rtc/nxp,pcf8525.yaml
@@ -0,0 +1,80 @@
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
+  timeout-sec:
+    description:
+      Initial watchdog timeout in seconds, rounded up to a multiple of 4.
+    minimum: 4
+    maximum: 1016
+    default: 60
+
+required:
+  - compatible
+  - reg
+
+allOf:
+  - $ref: rtc.yaml#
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

