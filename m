Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419744;
	b=w+Q5o7hSm+VnU1BpzJLN7qNmyQdqcAA/UXrkHLs8yKBuHHVqBe3QddhenaoS9lXYrm+X
	 aYxm8ZP5kBK+yB+PBpDMHWdBZQ9PS0kJ43Z3uT4WKtOQgB+WJTwqz9YIQLPt+wxTwNqAT
	 fpOuuyVxUTtuta3qjFdpjDRwXxerEpjKI844GxJx9vDiMCAUi4PPXTZDk9BA/1xexPi6E
	 Auc1AWvhIhTqftpoTNWIuEgSG807sH7vmwrJGI5WKdDsMtnwnoPecZJ6aqpsPQSUnqGSN
	 uUFBlBC5EbOMeHTtZB3Y+nXOR6x9svS3jUKYyJQ17K8B8j6ebfi6P/ODWaChLrq9K8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419744;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1PWKDTtUIqcNMViH1ZkOibObnzlzAUo3FNo1S0x5buU=;
	b=EHEQB5fpj9zPQYLDALyf4g29e8Dp8nbqGwv4XNdaNg/jFFXX6TzTW+ER2ZMXFfPEHH0Z
	 F/CjH9QFCH1E/8mjooDIJFf2NlDmuWMx9pK1LdZ0FOwGFgP25HmzDA3znobRcNMGPi9l9
	 Pxt5ulfF3xxHETqk1WyInw6JzJuCMxU+41OIGszV73IRVLjuDtUhUG+XeEjq8YNRt3ajh
	 mqo+ZHhu/GIuI2zUbCMdpfUXr1DlTN1E3gXVqcvMR+u8EZUnjlAOYQNaVXGUhFPE/4XcI
	 Lag+mw9n9gDXOY29OyypUZKmT/yTeMrieEIncx5tFa2FGwkllmyfaJ4oy0wg35FX6JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=awY3Foz1;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6588C606A31D
	for <linux-watchdog@vger.kernel.org>; Wed, 16 Dec 2026 11:15:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6588C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=awY3Foz1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=from:to:cc:subject:date:message-id
	:mime-version:content-transfer-encoding; s=k1; bh=1PWKDTtUIqcNMV
	iH1ZkOibObnzlzAUo3FNo1S0x5buU=; b=awY3Foz1s36tTgWxs071HIerWRpS6v
	1HuzwQnCL2RohW1ddTHR4iXFdJa39BizjNHtOpEmcLUJP5b5H4YdymEh8R2E7W47
	Yrq43AWhrE98tF9kK6RXE/fUyHo3GbGOD/XYE29jJ7XBA3oMjQtpbsf4oyK78qXL
	WhxCglrdqCqSwjFI2EyiCkoeqdxrwMxyQaCziN0RT4B3TRpj1IJchkSSOdz/gJfF
	BOeUl8t6GojnRruQwSdXsT3s/8+JKUVDYvBM1jX3BaetMkmYfOZPtzO4H7F7d0Ez
	+I7ch3DiZkJ9VyTu95a+Syf5tE0aIckbX68B4ghXnvaNIvMTuAUMzpmQ==
Received: (qmail 1020297 invoked from network); 16 Dec 2026 12:15:40 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 16 Dec 2026 12:15:40 +0100
X-UD-Smtp-Session: l3s3148p1@16AhZb5i8Ioujnvj
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: linux-renesas-soc@vger.kernel.org
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Guenter Roeck <linux@roeck-us.net>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-watchdog@vger.kernel.org,
	Magnus Damm <magnus.damm@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Wim Van Sebroeck <wim@linux-watchdog.org>
Subject: [PATCH v3 0/2] watchdog: renesas_wdt: add support for R-Car X5H and Gen5 SoCs
Date: Wed, 16 Dec 2026 12:15:28 +0100
Message-ID: <20261216111528.5204-4-wsa+renesas@sang-engineering.com>
X-Mailer: git-send-email 2.53.0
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

Gen5 describes a second reset, so update the binding description. The
resets are currently not used in the driver itself, so its change is
minimal for now.

Tested on a Ironhide board (R-Car X5H).


Wolfram Sang (2):
  dt-bindings: watchdog: renesas,wdt: Add R-Car X5H support
  watchdog: renesas_wdt: Add R-Car Gen5 support

 .../bindings/watchdog/renesas,wdt.yaml        | 29 ++++++++++++++++++-
 drivers/watchdog/renesas_wdt.c                |  1 +
 2 files changed, 29 insertions(+), 1 deletion(-)

-- 
2.53.0

