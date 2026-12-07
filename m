Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796634700;
	b=qrevUexyNxdcoVkpq+RU7zbAr/XdXV2MKJuy5GQRHHqyQfSt7IISRCtQt65VqnMFhpj8
	 lc7alrcCYNr6N+GhTrs2xcDI6YXDFWyYgkPj0xzuNvaolSk4GINc5Rvmo0/cRrMSStCS4
	 eqTCjvjOgbqM4hNPcqdi61eOJ7RdtIDGa2MEwddHT2oPPZwiTZOi2wGcSl/36o1sb3tGP
	 ILN8BDKiNe5M8CSv9E4/vD1MxJZKUBUr0clmRnBc5N9bSqbU3NvRElRNr/JraYCrbr1Na
	 tnZv4oDoQgkbV8SwYF0ca5SfeAA0/zW5WYOK53ouWY/TType69gsMo2bkDqZpYPhYbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634700;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hVlHGYr4dQvLgP8k7u9oNwd5oGRY1vFsFB+ALLEQaJs=;
	b=d/5dEqis8wf2caj0wkjLon95cDaeWDhvsS7v61YxesyXwbDxf47Z8zg3FYqFW4QhEDxP
	 njJPdzMRmJOeeNNAb7yFC2ipUmB2sR3iFeIzRA7/QC2+LX5XkUzy3gsUaSAfET4ZvAawl
	 a8fvk2f6Xq/p2N51KQ+IxlcYVHo029JBcQAdgVdi0uG69FDPH6f1ojU7Q5ho4eLzgZWjF
	 cqS2Dtv8l7XLgyUoqFLUAOXljbomsW9wKObKx0j0OPZmTUzGtjq+ssK/kymOc3Votr6ti
	 tQXN3tep4pCzgjxZ9S9g7p2wrHbZMXqidtXCrkxQ5hcBrdUJnyiRaXM3YDunwIvbbOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=fkIRPzIc;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DA81606A324
	for <linux-watchdog@vger.kernel.org>; Mon,  7 Dec 2026 09:11:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DA81606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=fkIRPzIc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=from:to:cc:subject:date:message-id
	:in-reply-to:references:mime-version:content-transfer-encoding;
	 s=k1; bh=hVlHGYr4dQvLgP8k7u9oNwd5oGRY1vFsFB+ALLEQaJs=; b=fkIRPz
	IcvPJQbPjq6r1IygkRSRsJkDHL85OOFfRWqUJIXgTQkdUvsaUP7+qMOquFPA+5oX
	dBj30Ozyt8cw42bpFHlyEOcgvJvwiPZPShoIRPvm73RARgSOf2GSVzn4W/k0rlqQ
	aZGlXUupknUZROQFJcpCkrW3rdpCgfjaEPVA/KOl/umt6kDnwoczF54iWTca7NvV
	dyZgkmj1itQVfWBP2bE6LsZKKHtQtWNYDGctD0kRp8ma4pTt6/lOw32+oPj9TamX
	JJETD0uibZPZKIcSYHVNUK688rbCXgOB2byjRqf5B1dNk9W0tLOBPwV89s4Q2Ex7
	yRtB0IW9N3f3WPGQ==
Received: (qmail 1820559 invoked from network); 7 Dec 2026 10:11:37 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 7 Dec 2026 10:11:37 +0100
X-UD-Smtp-Session: l3s3148p1@LrvsnAdilN8ujns0
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: linux-renesas-soc@vger.kernel.org
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Magnus Damm <magnus.damm@gmail.com>,
	linux-watchdog@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: [PATCH v2 1/2] dt-bindings: watchdog: renesas,wdt: Add R-Car X5H support
Date: Mon,  7 Dec 2026 10:11:28 +0100
Message-ID: <20261207091127.6862-5-wsa+renesas@sang-engineering.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207091127.6862-4-wsa+renesas@sang-engineering.com>
References: <20261207091127.6862-4-wsa+renesas@sang-engineering.com>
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

And with it, the family compatible for the Gen5 family.

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
---
Changes since v1:
* added tags (Thanks, Geert and Krzysztof!)

 Documentation/devicetree/bindings/watchdog/renesas,wdt.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/watchdog/renesas,wdt.yaml b/Documentation/devicetree/bindings/watchdog/renesas,wdt.yaml
index 7aebc5a5cf17..b0938716774e 100644
--- a/Documentation/devicetree/bindings/watchdog/renesas,wdt.yaml
+++ b/Documentation/devicetree/bindings/watchdog/renesas,wdt.yaml
@@ -51,6 +51,11 @@ properties:
               - renesas,r8a779h0-wdt     # R-Car V4M
           - const: renesas,rcar-gen4-wdt # R-Car Gen4
 
+      - items:
+          - enum:
+              - renesas,r8a78000-wdt     # R-Car X5H
+          - const: renesas,rcar-gen5-wdt # R-Car Gen5
+
   reg:
     maxItems: 1
 
-- 
2.53.0

