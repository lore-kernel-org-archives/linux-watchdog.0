Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798296646;
	b=evZw6O+f5Xe3CCR/Ok/CgU5Q/beQRuD3l30GGk9Np4hgmIVV3h4dTYma1lS06rQlzF5R
	 xBaKqj8UKndsrm6S8C1uAv53VfwbPO1BSGENWQLKELLb3ezPCCwA0LIMGNMFBqMWl1kZZ
	 Xr+zfQAR3pVm3UcxojO6wl3OlsO4xQTOL3IN2QlRMn7P42E+JnlcfRMgWdh0jlog3qnRU
	 4bgsJpm2LzNUFsRESXjHc/6DbwCaRsFWOeLXAqUYYpLrWBDZJBln3/aWDHKbisQ9c/1dw
	 Gxs8UEj5jcsGLbDzKrrNn8p1eTC+nXnU/Kt6aT8tt4yASchD6skWiLSz5ijh/KHHAlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798296646;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Debian-User;
	bh=EoGfr8vzbC0Ltjz5Sm27X+cqZogt4o4TcAtmWue5iVU=;
	b=nKorSHi6u/1p9HMSITXP6oMEBzgs8i8uiureeiCdRfl6uuGsO7jYEqCuNA0hOnHMH59P
	 TArhq+b1+n8njeDJLDKAnE9npQQJIr1gdZVD1KmckWZbCvieUr+GIh/Kj2jNP2SFNZqsQ
	 Yvm+8Ew5ei1N4nNrSwffDH71yYzwn6T+Umpxca43EgZ7CQK+iy6iK1Gy7ayYmngnXeBOl
	 gk4KjxOujRpQnj9bDXvzMebH1wKFK2OtsaF18lvC936/sn1hu/twhaGszMlqd9vkf2X67
	 b3jfgFQbwe2vbo3U2A1Wgrzn74+zUxidvP6ESOBy4yiibwlnRQbuMHmjZ49akpKHFDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=IKNnyFEo;
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93ABB606A31A;
	Sat, 26 Dec 2026 14:50:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93ABB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=IKNnyFEo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=EoGfr8vzbC0Ltjz5Sm27X+cqZogt4o4TcAtmWue5iVU=; b=IKNnyFEoQLaq3vE/dfdaztpl3s
	kw9BkWAFxJgZURCwoexYE9BWz769Be2MQ/HvNfaD/QvvBo5MbkQNeVPkH0ZPd1f35CE+D4yCenJ9z
	0hxOGaV/J4kLB2belo7dgGioXcaNv/j57eOCAr/7TSOxx0iGKxMrIFHe8doT2QL8t7MeG+EANNFn/
	WTy/j68aI0HGoXZsogKFA5ZTJhL90Bo08d+IpsdREeXm932EmKt92mEbQ0BPGtIFr0mD2FVC/svQ9
	JqJZYOFu6OfDtWhYzMCqswEZDiLdic18LoJhevA6lE7iqxS3sIuwolxrEzSJe7m5F00DE5QCqjmhq
	hFK8DhQg==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xhT6X-004jCE-38;
	Sat, 26 Dec 2026 14:50:42 +0000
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
Subject: [PATCH v4 2/5] dt-bindings: arm: mstar: add the M7642 and the FFALCON
Date: Sat, 26 Dec 2026 22:50:01 +0800
Message-ID: <20261226145004.5-3-emfox@debian.org>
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

The m7642 is a TV SoC that MediaTek markets as the MT9652. The 65S535D
Pro is a 65 inch 4K television from FFALCON, the TCL FFALCON brand.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Emfox Zhou <emfox@debian.org>
---
 Documentation/devicetree/bindings/arm/mstar/mstar.yaml | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/mstar/mstar.yaml b/Documentation/devicetree/bindings/arm/mstar/mstar.yaml
index 937059fcc7b3..d9ec936ec66b 100644
--- a/Documentation/devicetree/bindings/arm/mstar/mstar.yaml
+++ b/Documentation/devicetree/bindings/arm/mstar/mstar.yaml
@@ -37,6 +37,12 @@ properties:
               - thingyjp,breadbee # thingy.jp BreadBee
           - const: mstar,infinity3
 
+      - description: m7642 boards (MediaTek MT9652)
+        items:
+          - enum:
+              - ffalcon,65s535d-pro # FFALCON 65S535D Pro
+          - const: mstar,m7642
+
       - description: mercury5 boards
         items:
           - enum:
