Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797028762;
	b=HG3djLpuACm2tDFpmq80dlm9IyJw0SikQqm5KE8fdIpBgLiwNkPt//AW/3veIzfFUA0r
	 iM4mQji539CMAWrB+NeoXJOid85MJTNLuOsVrshyEHh1Asix21k0t8fDlwXJnhsQaXD0k
	 cmvQSWZGXwT8NHC0hpHqpUvyhPwaQ+RZsusQDP1xRoS8HcblvL3PMDAL/CxYUhCdrAsXZ
	 kNK6N0kBvweb48pdgJ7HIFh6uviim6aJkihjwFrSmWI78JxTFgBuJr2I+/2vrtWFwvNn6
	 9hR8o31iQiDQoeIONfvU33bhmMvpiNJZoEm7PYUMdEs/BM+rOHgNhAGEcHW+Iu6e64Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797028762;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5KAp+jYu1hf9EvixZ0XvVv2oxsUAAfAyKWYBGqYylpg=;
	b=DL9dJ1+RvyXrqCoSC0cqzyJTW2/1Y7DnGKQsXtrN1OELforT8sSIROkMMgoI4OMYndNe
	 jRvaLkPa7wo9BJy1FouSxLeZmkVwtv+kR4zBsx5btYtmXs5fUL/4mvuTyrbrTRDeNj35C
	 CgfLWlGw74kj7+x5REtPDGpuSX5pegbeTi0KAua1iEKpdxM5DJCfApSLIVcaJSPjDIGn3
	 DREJZmpPqK9H6F6e5cT8GbqcYYnz/8Wub9R60i2CQtutrNhOnf68Kzg6qWOGCuP0QOHLH
	 Zfk+MMem3M9iecykvgHqB6xj04T/BEzKSr1TCaLoVnI1r4mtudhQI2pODvDyZUV1TYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UNbbBXnQ;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6D49606A684
	for <linux-watchdog@vger.kernel.org>; Fri, 11 Dec 2026 22:39:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6D49606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UNbbBXnQ
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b5e015ce05so1003661a91.0
        for <linux-watchdog@vger.kernel.org>; Fri, 11 Dec 2026 14:39:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797028761; x=1797633561; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5KAp+jYu1hf9EvixZ0XvVv2oxsUAAfAyKWYBGqYylpg=;
        b=UNbbBXnQzo8nwgR1BY11DgGK+0tjVJx6I29djCOlXC3g/bk9dnJgQfq15Figzlm+UP
         IQfIefBnrlEaIZlNsC/s3aSBPAgHMPM2AcKzs16BhLCA86GEIZBclNk7NzijkH3uZL53
         O+Ah+zosdgZp2O0Wj3RFU8AHRnqaO4etD/hrYdFrr8DbGsWoRZQGiCwBip2lzHh2zVQK
         q3yKvXU4Q3Lub3YakdK40PprfFzQAt3dyyO12pNIfztBygsuHmQXdAf+0PxdQMslx3yS
         pULhDIBfOvSDijhJ6adTWXIh2bC4JyuPJN7i6WP9w1G99kRm8EAAichLWYaSajOHHN8j
         tTSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797028761; x=1797633561;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5KAp+jYu1hf9EvixZ0XvVv2oxsUAAfAyKWYBGqYylpg=;
        b=VDuXbwj0uddBIpaPz7t4HvYJy9oSV3QNxlkaD4WRrhVvlZ9qXJ1PRMuHf7/wnhi7OR
         FBn026mnX8Eutvznu6h0wvnux/UzrWWN/iEsCKDW1QkjzxzEpDDf85QgTcMZpveofSrJ
         AVlmJK3FTqlIpXEIs0bfDf6JjbRITORqdnzK/CjqpDcW1sE5lZBFfrimHmeLycSem85g
         0Esx1asUNnOdUWKom47YRkrAF087/E1TXd64QtIaXnfMxF8McJ29vCJzhM942HKXmkCt
         ZJRnXURRpxtqioy7uhSFO/uWW2qMbPbkJ3Q9n9v0fksLv9o0tDKYXH3X1EFbBPQHoDUQ
         9ZNA==
X-Gm-Message-State: AB4q+uGKigKf/J7znWPOD6FAZACOTzJO1gxYw4Z9Bc336tMmq/4MtprU
	/BcjacXGHoiS0UQqtXVFuDkvHZXS8IpKEC8gTwT+schA9GTCRw9rR+9e0YkZPA==
X-Gm-Gg: AZFdTZeIZ0Du6Dabt1sbgN2ymUZfJAOQJU7Vs7Vt5+onJm/YTZDha4L/mtoH529Z5DR
	sKFShRZ5hG3KYySRNG+hj20ZiO2DAJENlvWVR8V7V3JZQt7HNisT0V95OpH19/4Z8+1AU8ABmgW
	xcLpq1DcPbjq9hiiLCLfWpv7Rbl2+Z7ooe/1JHyA6BfXkNMcPxuYRuf+XJ4N0V2GpEvRNvRFcaS
	D4X2rn6m1jPMk5D4rbFhZLMDw6N1Ns6uP8FK+84QmmXPbJcLVlna/MBzT3Rmh7nZUrVO7Ytmclz
	kuayEjLTOl961ybkn8/L3rWvhtnRE/q2PqU4U71ybWuIrCOCDYtw0Qkxj8wxBEUFuEeUClkzlxA
	paiLNt4wY98CdVRzDyezq54O4586x2yPTOTelQjkq5JH9I6MR3QNIxpkgarWxrEaWfuyGFRuOn+
	xsl++5sIw/7BCHNM2b7BMGKCeEQgEygoKIgTBoBDPwiVt4CHdMwcZkahfYusMDvEzAIX/OJbh19
	MNmxVmlb6Y3rnz+osCg1ApzJOlFicXQzBkig/kHyVbBADAtsK5uyfbnuuKrgFM1WaFWQ+ztadLX
	Zj9iY+9V06TeRacpC57ScdE2rYk2vL1j8No8mJOGMfyRPelK9vNqxTUA
X-Received: by 2002:a17:90b:57eb:b0:3b4:d4a3:3a47 with SMTP id 98e67ed59e1d1-3b8ba695635mr3679152a91.13.1797028761100;
        Fri, 11 Dec 2026 14:39:21 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac5:661e:3050::4d0:31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bedf0949sm5537475a91.2.2026.12.11.14.39.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 14:39:20 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: linux-watchdog@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Wei Xu <xuwei5@hisilicon.com>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v3 1/4] dt-bindings: watchdog: hisilicon,hi3798cv200-wdt: Add HiSilicon STB watchdog
Date: Sat, 12 Dec 2026 06:38:44 +0800
Message-ID: <20261211223853.1543818-2-mmyangfl@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211223853.1543818-1-mmyangfl@gmail.com>
References: <20261211223853.1543818-1-mmyangfl@gmail.com>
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

Add Device Tree binding schema for the watchdog controller found on
HiSilicon STB SoCs.

Signed-off-by: David Yang <mmyangfl@gmail.com>
---
 .../watchdog/hisilicon,hi3798cv200-wdt.yaml   | 52 +++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/watchdog/hisilicon,hi3798cv200-wdt.yaml

diff --git a/Documentation/devicetree/bindings/watchdog/hisilicon,hi3798cv200-wdt.yaml b/Documentation/devicetree/bindings/watchdog/hisilicon,hi3798cv200-wdt.yaml
new file mode 100644
index 000000000000..189eeeff9328
--- /dev/null
+++ b/Documentation/devicetree/bindings/watchdog/hisilicon,hi3798cv200-wdt.yaml
@@ -0,0 +1,52 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/watchdog/hisilicon,hi3798cv200-wdt.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: HiSilicon STB SoC Watchdog
+
+maintainers:
+  - David Yang <mmyangfl@gmail.com>
+
+description:
+  HiSilicon STB SoCs integrate a watchdog device, which triggers an interrupt
+  after a configurable time period. If that interrupt has not been serviced when
+  the next interrupt would be triggered, the reset signal is asserted.
+
+allOf:
+  - $ref: watchdog.yaml#
+
+properties:
+  compatible:
+    const: hisilicon,hi3798cv200-wdt
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+
+  clock-frequency:
+    description: Frequency of clock in Hz
+
+  interrupts:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/histb-clock.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    watchdog@8a2c000 {
+        compatible = "hisilicon,hi3798cv200-wdt";
+        reg = <0x8a2c000 0x1000>;
+        clocks = <&crg HISTB_OSC_CLK>;
+        interrupts = <GIC_SPI 29 IRQ_TYPE_LEVEL_HIGH>;
+    };
-- 
2.53.0

