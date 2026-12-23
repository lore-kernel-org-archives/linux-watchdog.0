Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798019821;
	b=xVdpqkU+fIOSuaoYLYEpq62gxiR3QtQoxuSoLvC3bND8fGdqQIYZSyDBaQQKWmCYxl97
	 DLjs6wuUaIi9J2xOZiPhyIwbxQoAPE/K7mm91DOWuU5IptAeFompv1Boa1YPjbAMy4AX/
	 8RkNPZAiH4JZh1xV+4dyqRZvfldMlbmC01CrALdhZcwRLZ6J1A9FI6h+ExRYn1qvsDnsO
	 lrBO7J4aDy+loYnthS89SKF3/x0AJgnIl/PY7vI8KqovSOvwksVwgoPtdbyYWSmWEDYLF
	 r2iWqpgZSaAJW5pgynqjJ5X5Ptybrolay96yVDhlk1tptvF4W2zppdiFR97kGwObfjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798019821;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UMJIXRSHxgvLTWoQq7pq0iU7goHK5ZcngfrBGuVEje4=;
	b=gbSragc3fKgnSO1GQ8KvaEzYYvuRgUT3C/VgixnCQNK6GF/I3OkF89sCogMQEDPP6SwB
	 mBoQKNKHyhsrcjBzXx+f5b6l5U1zg7NQBcS4g/VS5hpr5hlSI6vin2+tEWt90iWkY9ghd
	 cjtRVkTH2zzhco34Epmda/bbUNpBB/7RPqdQDa9XfGhShucbcP1SLLJDkRR4aTNmYhUJX
	 f1faWJmF56C1s+36avrWIwkJrB1zdeQyVj87uhxRXcsbSM3VmFgGGkvBrH5RuyatG7dVf
	 Tz6cmIkpBeMs6VxgYIVoT4xtEWvHux0ngQJNMQ58uF5L0WZkQuV2skyY9vmRnXMz7bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cOTL2MeE;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40D81606A33E
	for <linux-watchdog@vger.kernel.org>; Wed, 23 Dec 2026 09:57:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40D81606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cOTL2MeE
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8e0aee413c2so613146b3a.2
        for <linux-watchdog@vger.kernel.org>; Wed, 23 Dec 2026 01:57:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798019820; x=1798624620; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UMJIXRSHxgvLTWoQq7pq0iU7goHK5ZcngfrBGuVEje4=;
        b=cOTL2MeEzrlltfnMQKXt8ipI15elp83KM1I/VRtu272R8+QcbePciPWFRLDgFYwpPT
         GzrPnMTxLkLvdg2a+GawzBR8Rl5TlPjd0xofSVzsLsY5nc3mA0kMvwR6DSkuCzxiyQP4
         sq7RrJ9XASQpN4CDKhWo1hYnx+dW6Sv0la4vf1cFh5x/cRjQLP2pK3RSzo7sJhPqEJtw
         4UiZpBOTGsG0uHHqJRckQttu/23BM30/0BYTV5LFvW8ji5jjzOi0JYgdYeCuHakWUU1P
         rd6J4uvGlDFfaPtsVRnOTXWkXSg1zkZDhZUY3d3pq5BxBclLvmpA0lDPUZK8fvrFk7fY
         S1DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798019820; x=1798624620;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UMJIXRSHxgvLTWoQq7pq0iU7goHK5ZcngfrBGuVEje4=;
        b=csX5kTD7gH2/eGLApaQhDcE+8RKkbzVBh4ncwQDScFRwSCLK4+TbD8Z8QgINVGzmLL
         NnUF1YqNLqCby0yMAuqr6OZSSdowb1p+TcZ73nHuzjC/rHcf4m8e/3lPGSvD4AQ1NSN1
         YJjETix5uKoE0TpAsfYuM5KCq5U1KKYQw8HZ5oSplBbr1V+DgCUXNVzUZuWUgwuXrsAM
         /zCGYCQK+SP/izNESpsG/eGNNzw0gKQlTEox7HOLzp4Cy6hsX+2oRs3GDRDj5/LLRXFD
         cUhhrL0CAyIPRGlMV83OevceDqplw2b4C5BFFy4cY16+Nq/RSHFWf+5tkLUMELjm2bIU
         PnXw==
X-Forwarded-Encrypted: i=1; AL+hErF2cFG8F6ofIQ+5qKoKGTq1b2nm4Z/+ijOc9Sq97G28BYb6W0sj2tOD/oDgKxhJOshFH12bF4BP5t7YkS6NWQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGr+HpcchlGzt1jx9JXGjEtzbPi/Au3UNvqUbZCwfXyHnQ3HIql
	WJrJIo8wAGWekQ1u8T7ef52noib2wrW8rAwLxrWUDOU29tGvaWopvwy6
X-Gm-Gg: AZFdTZdQagCjFYdm58nuNSmv9lP1ksNWfic+VX7VGJTxii+yXP9EoSC53sviZS7va6S
	XMjuS28odtHUIrNF+eE0qoxThVtbRxJvY4/WcxK7cmf9cniOahGfS36S0pyerLLMrqiCbJdwBqo
	wWALHcKQJBlEjmpqDDXpru9zgM6wsJwb9kK2hf/jSyq+8PeTfz/02WdUr+z5IzX3hTrl8t1zGiC
	28LpPRNMunEUDQuy+FOYpjQx69r4vtdSFHTg3JTDEyHIN+yRBvW1mJizq7U3bKhe8mhz9c4G1vm
	K4Sm66td/BNfcLYbONeVrj6ME4x6DfDNDtW3Y+2mMM9BGGYBiygvoDwkjceTGIcjPsYHP2Z4rSA
	hB2LiUZqpMJGUWrKsXTSRKGbP6r4sr+4mzgDcYjcr18YcqRtkHLdHtolHDCinidsarTcUASqkh/
	zEufdK7gcOUXuC8TS3h9eRXSQYtYX9kCXBx5SqVaVsXMauccxeh/3AWJS/MczpR5CCnIk+DrYxN
	KpPCuuIsk2SEecDR4Uuty6iN6kVQqet/tTCH4EKYwLJ1ca7U6S0CQahW7rjPF/qIXpbarIy9G8y
	PZOaE1rmfngqonV8BCIWGPHQfmxVuu8G1XAm9yA/+0NMzAZZCfVYL47ikz2hjhVp
X-Received: by 2002:a05:6a00:f97:b0:8e0:89a7:201e with SMTP id d2e1a72fcca58-8f274e29aa7mr4298827b3a.52.1798019820442;
        Wed, 23 Dec 2026 01:57:00 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2460984d9sm10315005b3a.5.2026.12.23.01.56.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 01:57:00 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Ryder Lee <ryder.lee@mediatek.com>,
	Chuanhong Guo <gch981213@gmail.com>,
	linux-watchdog@vger.kernel.org (open list:WATCHDOG DEVICE DRIVERS),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS),
	linux-kernel@vger.kernel.org (open list:ARM/Mediatek SoC support),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	linux-mediatek@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	Akari Tsuyukusa <akkun11.open@gmail.com>
Subject: [PATCH 2/2] arm: dts: mediatek: mt7629: Drop MT6589 wdt fallback and add reset-cells
Date: Wed, 23 Dec 2026 18:55:29 +0900
Message-ID: <20261223095529.953352-3-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223095529.953352-1-akkun11.open@gmail.com>
References: <20261223095529.953352-1-akkun11.open@gmail.com>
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

MT7629's TOPRGU reset configuration does not match that of MT6589.
Remove the deprecated MT6589 fallback for MT7629 and add reset-cells to
to expose the TOPRGU reset controller.

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 arch/arm/boot/dts/mediatek/mt7629.dtsi | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm/boot/dts/mediatek/mt7629.dtsi b/arch/arm/boot/dts/mediatek/mt7629.dtsi
index acab0883a3bb..6ec10a295f0c 100644
--- a/arch/arm/boot/dts/mediatek/mt7629.dtsi
+++ b/arch/arm/boot/dts/mediatek/mt7629.dtsi
@@ -141,9 +141,9 @@ topckgen: syscon@10210000 {
 		};
 
 		watchdog: watchdog@10212000 {
-			compatible = "mediatek,mt7629-wdt",
-				     "mediatek,mt6589-wdt";
+			compatible = "mediatek,mt7629-wdt";
 			reg = <0x10212000 0x100>;
+			#reset-cells = <1>;
 		};
 
 		pio: pinctrl@10217000 {
-- 
2.56.1

