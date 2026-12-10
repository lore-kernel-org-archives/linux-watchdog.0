Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903585;
	b=reO+Jwr1T4lDmJVN28i5XYVfhZpXauZqK+7+3zYzIkjPRFR2JazoAhEKXXH0UnWY3LRs
	 00KRbhsonQz7jLLmwIcrQ7EZzE6CClRiYbruHVYxd+mbhQGqoAh/GcSkaUyFvhRH2DO3d
	 WwsIa828oWNUCcfQz1iaIuAt9tcH2x9NLrXE9o9Qa1k308+ge1CTD2D47ntDbyBE8JT1y
	 7Z6JVrhRSQND2MoZ2iXPyoARyKRtYe110YotTc485nIRYuVZ7aFQXMVTd6Xruq6ArgLGy
	 6SfZye1Mm+NmOrXmrqDE3RYv98VQE59v4/4GQotassEe1M3S/gus/8vFiOn3srRBTYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903585;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Debian-User;
	bh=/s0hHxldv3oopIOMdNJ2uRAqZPlwxl6kZfHofXBxfQU=;
	b=ZGEvSUx9mmF6lmzH/NZf/9NiaU4D4mrD91HoqsiwyLWjYxNiY+dHAFCGG7gQOr07bu2G
	 qJrGqzIlL0xEMcdnse3B776WZATTivg4UCRiD8AWYsvkEpUMhK6vkyQGJYT9gbWfOsQtq
	 LrWt0HEmXigXPaXbczscAfJ4gZ+ThRiv2JtBDe2g3bMUOkPlf7BChyzUwcyrw0057LS0X
	 /rNnaZFURNdSdkJ/5ZyZ5TyDVkVOx9pG4MP6r5+8DTeOAiarqCLZJDJ0GM6NYrP+K0Q3z
	 85KWmjX/6vvAZ7Nu0QHk2yi3hsSxANJ+9EkK/qzHp8QiRSMdZuN7T2IWEB+uDPm/DNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=IifTtL5G;
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08A8B606A31D;
	Thu, 10 Dec 2026 11:53:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08A8B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=IifTtL5G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=/s0hHxldv3oopIOMdNJ2uRAqZPlwxl6kZfHofXBxfQU=; b=IifTtL5Gd9ADcOBxdVm7uFld7b
	L9Sac8pD6Pk070XuXiWQeNFFYBgZ0sTbFhkYx9OEnd8qVPlOJATCX9zoD4UfniE1ivMUvN8TcrwJx
	VOGfnbKmnfoCoZ51xnfiegNPGjo/S+C82sJXVbC1Ydcem1bTIosK4taet7PeJdfiimn7cNu3Qmx7j
	faCASV60dWdxsK1lZG/DEH4IqoO8RelKnl3syrymEcrrFpbCVtfOiGTeIKOJ4MAz/8kOvcW7Bq0Th
	wHu9aQMyb84WGIJasn3QU2FfClOhPaV+Gfja9izUQ18l7wxdU/L8S5bvW2x5YFLbQtS23P/sg+Pds
	byrlGqBw==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xbchn-000Vki-1a;
	Thu, 10 Dec 2026 11:53:00 +0000
From: Emfox Zhou <emfox@debian.org>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>
Cc: Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-watchdog@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/2] dt-bindings: watchdog: mstar,msc313e-wdt: add the M7642
Date: Thu, 10 Dec 2026 19:52:35 +0800
Message-ID: <20261210115236.7-2-emfox@debian.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261210115236.7-1-emfox@debian.org>
References: <20261210115236.7-1-emfox@debian.org>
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
X-Debian-User: emfox

The M7642 watchdog is the same block as the MSC313e one: 0x00 loads the
counter, 0x10 and 0x14 are the two halves of the timeout, and it sits at
+0x6000 in both SoCs.  Add the compatible.

Signed-off-by: Emfox Zhou <emfox@debian.org>
---
 .../devicetree/bindings/watchdog/mstar,msc313e-wdt.yaml          | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/watchdog/mstar,msc313e-wdt.yaml b/Documentation/devicetree/bindings/watchdog/mstar,msc313e-wdt.yaml
index 33794711c594..67509adb8c2d 100644
--- a/Documentation/devicetree/bindings/watchdog/mstar,msc313e-wdt.yaml
+++ b/Documentation/devicetree/bindings/watchdog/mstar,msc313e-wdt.yaml
@@ -17,6 +17,7 @@ properties:
   compatible:
     enum:
       - mstar,msc313e-wdt
+      - mstar,m7642-wdt
 
   reg:
     maxItems: 1
