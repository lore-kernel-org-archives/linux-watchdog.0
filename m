Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796372410;
	b=X8RNmO1QH1M6tqMPF98xMWbd+NIJ4t6jT/vwEGl/QlCVoN6ce2hXJ5ju5IkGBtXZstEy
	 SpqV+8TNtjsg7KQJ16YKWLUWS/LH70m7321+cdGiwCqiVBSv0Ra/ImP1Y/fZIcYELb0jp
	 UUET3zFfsFPfV6TA4PJwykImwqWZNT91ErhxFKtflBBtP5gOUwWXt7adweNfShpjs+56v
	 MNzsV2HELGEKkNdqA275/TtQcKXc7V/u5iDxa5zeIELud/3vL1w38uIjUSCM3kqIw8fUY
	 H9D6JVJR99SegIx9P2rkPCxdSB/Uwetfhxq2c3mbYEbAyYJ9FgFcURZRl/jL18l/fLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796372410;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eV79TYM17OoQt+Duue5ffMhnOu7AtX1ZAMVuKKFoZhg=;
	b=YSwawbZEIjWsf1J45gl8i/16JfBb6+GPtYJqROPzq/4o/LRy4a48BeLhrazcKgefIdIH
	 i3ydRIICDzSdY6OYAC0YAq+ox15r8mJ+WKDCrczz+nHl/XkZTkA4X4mb8aqdW8SKBkEd+
	 ieeAgX0NBJeCreS4ACCobXNl1oC9OfUf7bClGcZrE4BWmltpxaMocJ6EZlYEsPp9lr82b
	 hbWErX3RvtW8iuqchdW/egPxVbUFJwfSl/U4/4pchRB31o2uGhtutsqiIN/nb8L3Mn9Vl
	 PpoBK53hfhhFdBTZOM/HPWc6WhO20rGT28J49234oEjIZ8uonSSDn8KRbYP80ZFGk0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b="A/xEuPIz";
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A80D606A330
	for <linux-watchdog@vger.kernel.org>; Fri,  4 Dec 2026 08:20:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A80D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=A/xEuPIz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=from:to:cc:subject:date:message-id
	:mime-version:content-transfer-encoding; s=k1; bh=eV79TYM17OoQt+
	Duue5ffMhnOu7AtX1ZAMVuKKFoZhg=; b=A/xEuPIz7ulRGxsll8mEa0Xg/wdCeC
	0rdBWluNu25yCxmHYJa8KLfPix/97rqL3BxS1Bhu4K6+DFdQXyRlf/7fTxGO2uE7
	bghnP1vK4jZ2AQ5GbXo5Sp4ZwkH0svqCVNx/BputvFYV/jJYI9y6fPUYdxBpciqN
	cwnYYm5GSAcmb+W0L29thtK6Km7X/HQGQk5uCgbRAlaMqXWfkFWCtXGPPIJGBAm9
	YiunBiR4F4AwdU2X0rn6vIohoK9hRZ0RSpd4MilO5gpFC931ca0y6IprEUjOmApx
	h21EqJ33I+6eca1LK26jP+7hh8EgBgqy+5rRQUiRHhbMW7DTfKht7t/w==
Received: (qmail 622696 invoked from network); 4 Dec 2026 09:20:04 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 4 Dec 2026 09:20:04 +0100
X-UD-Smtp-Session: l3s3148p1@wOsKi8phmLIujnsU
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
Subject: [PATCH 0/2] watchdog: renesas: add support for R-Car X5H and Gen5 SoCs
Date: Fri,  4 Dec 2026 09:19:49 +0100
Message-ID: <20261204081949.3794-4-wsa+renesas@sang-engineering.com>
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

Up to now, no further differences are known, so adding support for R-Car
X5H and Gen5 in general is pretty straightforward.

An internal RFC has been reviewed by Geert already. As it is good
practice to give tags publicly, I left them out now.

Thanks and happy hacking!


Wolfram Sang (2):
  dt-bindings: watchdog: renesas,wdt: Add R-Car X5H support
  watchdog: renesas: add compatible string to support R-Car Gen5 SoCs

 Documentation/devicetree/bindings/watchdog/renesas,wdt.yaml | 5 +++++
 drivers/watchdog/renesas_wdt.c                              | 1 +
 2 files changed, 6 insertions(+)

-- 
2.53.0

