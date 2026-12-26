Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798296633;
	b=4AzItN7b562SFYMDT4anrHL5ATsyd74y10faAa1o3k4S6gO9IRN57wWFh9TdoprglA3r
	 w5PLhqN8B+MpX9/KarB9ZI2+4FPr2hnvBK13uRJFEaPxQ1qyYrOs5wX1R9NMe8PuDuJ4h
	 EejRy8XcR+GyUDaKqfi5IT9SPHGYWvZbvff/GUdDa4z21ForWMTzIkEnfl0KaUdW/HkN4
	 E8wTqKwyybSQVf3I2uJldI9bHdKUrHDhqH0hPDVb8/J4bH+XFQE/vELL7+e97N5GdNE6R
	 fzzQY8G2hQQVlz64bVzFNjPvMc7wKnUH6fmy21t2tjDBaj/4r7ZsOFFNMvjvVO0+GEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798296633;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Debian-User;
	bh=dW1a/Di9xi3aX2EcS3ASG7TB8B4DZ7eM80Im+Dr9VII=;
	b=48NVN7BFJF9rAqXR8MwjBmX7SAJhbFGhOYUxuTTpZJH59ZUFIqVLlQXn04SXd058LSrv
	 E815zgmtEPi+voniLEWJnIaPHfGvdOxNE5ry7MgL95QN+2JcPeBzVrSHyvjCV0n4YAOrA
	 e02vYc9vlfY7Wz1+d57vfv+3CyU40fpqq0dtssOh21qcOEiPIv0s1vInOLxDHOmCf+ofD
	 yj356E5UHyvIsTxET4HppS59mdhPu4+V2IR77xQJXTB0MKCs6zCW/Jbk1vFS3p+1G4P4W
	 TGoZRlQlsHyN7K3SYNGuDjr66XhVpHooByk6uZKpV1mwUDYe85K9xUCGUPCpFDdo4tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=qYIYvuq5;
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ECBC606A31A;
	Sat, 26 Dec 2026 14:50:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1ECBC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=qYIYvuq5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=dW1a/Di9xi3aX2EcS3ASG7TB8B4DZ7eM80Im+Dr9VII=; b=qYIYvuq5G+bVZYBup50VqR220L
	d3y5ugJwQYZLPXxSEloG85DSHhlYFWN+XTLSJdj7PgIdLAVHcgNv+7rZXYUYwZQsCyckEgl9L5T5f
	JPIVI3M0JmHu4j7QNz5pRQWwBGz/iORXIqWWgw7yEXHDpSRWbVKbAAxyrZX0YUXICWIwB9bz5EaP4
	HXgGepxd0xJ3Qaem+AzI/sYeftA4/ABNtCiJ19CooJKQHCtS5YNKYxxcUgcKiT0YYAutUeJ/UWsvK
	rtI6FYurHrKGwG0IFPUC1xtiWxV8ZWeYY9crKKyOxFCDEDm1oMXp+KBmhhzdSYqZfQHqkqMkd2ZFf
	Z+yOpzmA==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xhT6K-004jBa-2S;
	Sat, 26 Dec 2026 14:50:28 +0000
From: Emfox Zhou <emfox@debian.org>
To: Arnd Bergmann <arnd@arndb.de>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Linus Walleij <linusw@kernel.org>
Cc: Drew Fustini <fustini@kernel.org>,
	soc@lists.linux.dev,
	Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	linux-watchdog@vger.kernel.org,
	Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH v4 1/5] dt-bindings: vendor-prefixes: add FFalcon Technology
Date: Sat, 26 Dec 2026 22:50:00 +0800
Message-ID: <20261226145004.5-2-emfox@debian.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226145004.5-1-emfox@debian.org>
References: <20261226145004.5-1-emfox@debian.org>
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

FFalcon Technology is the company behind the FFALCON televisions, which
are sold as TCL FFALCON. TCL is its largest shareholder but it is a
separate company, and the "tcl" prefix is already taken by Toby
Churchill Ltd.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Emfox Zhou <emfox@debian.org>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93f1..aad42b2e93f3 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -610,6 +610,8 @@ patternProperties:
     description: Shenzhen Feixin Photoelectic Co., Ltd
   "^feiyang,.*":
     description: Shenzhen Fly Young Technology Co.,LTD.
+  "^ffalcon,.*":
+    description: FFalcon Technology
   "^fii,.*":
     description: Foxconn Industrial Internet
   "^firefly,.*":
