Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796372410;
	b=If3LBZ1DL3dlf+BjLQnje7LhD/s5eCVdxMCbtQjUEarArRFWP4ChBBEqbUYlXntZnTYO
	 5CMSEEWxSPdE7ObcTBHona1PmuApR9tYLUFWNi/BLrH+qEl799MOefrKRs2OyeekmWzPu
	 zU6q4hHkJ4XmKaT3+/fEdtyKdzTInesWSYhLCkfI2iC88Vw234K+8wqqLc2vlw8uyr2yC
	 GeMhfboB1H9ZahKAQRWB4XN/3Wy9mjnVqTHlt2DW5E+BF4AWCcLmI860dz6280WYrHy0y
	 fzCt3WlaY4oURy8smJL14a95swhdTa+NfxxpDPJl/hI8xuBUUQLWRd+xhjRPrQWYffw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796372410;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7QOzn5Jn1ubbi8CqMqtc8mSU8wcecmWLr97Mjcl0Vfg=;
	b=jpmoca+ZTy5nECIQl13b1pp28e6lxC7yukFmpNPqdQ0tGYeRUc2IkMT6jcHmfS3dd5oW
	 arjk0F4Z0Wxww7TgQJbBy1mxEkQg8A10avr/DGOqFJiIlmqlnyXgZomJvdHPMImjyCfMl
	 oMCI2uoL2D3ldya+IS2fJI7l91Ke9hPkW5XVHN0VsI7mBhuoGRoTMxKcOkQgDIEbxFnr2
	 b+MREwACAkXQ1AoV3EO5oGOTOL1vunoBAQlyhmV98HylTHACh1VWzAdDTt9+kB5QoKUkA
	 CaefRa/5uXHMBWFG9X1y3TURQaYtYNFU3VU7kDKe5KqFOSfs0wI9tplsV7CcTdEswOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b="l6H/Noyb";
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A765606A32F
	for <linux-watchdog@vger.kernel.org>; Fri,  4 Dec 2026 08:20:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A765606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=l6H/Noyb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=from:to:cc:subject:date:message-id
	:in-reply-to:references:mime-version:content-transfer-encoding;
	 s=k1; bh=7QOzn5Jn1ubbi8CqMqtc8mSU8wcecmWLr97Mjcl0Vfg=; b=l6H/No
	yb1djwgNFdd2bAzAD2zQIuLm3cpvb13YGX9WqsRCSZnJk8YgaL8rvoxvsPASWdEl
	nuQJ/zQKqSrT4GampQZXwMjJFDGsR0yFVIwvnqGMCQRm1Fn1jUL10rNp1Hmtwre2
	vBeDmos7y47vHSkk5SNMP5E4w6bYz8Bd6KbMmPTH37m+n5W6SJK7ApiG6bki+mxy
	rTxxyv5WU4nJSR7nFgjTMABqU/2SxWB3+qfPKp0hsWmrd4t6spCEtPggPNn+kGxZ
	Y7n5czl3p9/J3DprDTwFn4tq+D4NesuFvlpMWyGirS0pNnQ1cqo4tXcbbkWWhcES
	WnWs+K5g7A21CloA==
Received: (qmail 622739 invoked from network); 4 Dec 2026 09:20:05 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 4 Dec 2026 09:20:05 +0100
X-UD-Smtp-Session: l3s3148p1@2n4Wi8phprIujnsU
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: linux-renesas-soc@vger.kernel.org
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	linux-watchdog@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: [PATCH 1/2] dt-bindings: watchdog: renesas,wdt: Add R-Car X5H support
Date: Fri,  4 Dec 2026 09:19:50 +0100
Message-ID: <20261204081949.3794-5-wsa+renesas@sang-engineering.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204081949.3794-4-wsa+renesas@sang-engineering.com>
References: <20261204081949.3794-4-wsa+renesas@sang-engineering.com>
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

Signed-off-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
---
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

