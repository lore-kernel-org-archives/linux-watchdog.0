Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420683;
	b=AMQe2C/CdrRx70G0R6eJPudiQYEDWX0X7yrFgD7qx9IIsb0rhuzyaqxE5Gw+BCH5gF28
	 vy9No6Zai5Yajqof76t4gVmFgAOjU0rBuBtyIKq9NVricZb0I4oy2qbsOpp460J4aibO2
	 QzP7bfCWl+hVOg53D7/yoq8J+DFXoYX0Rqwki8F+aF1pttng2JhmxK+Trb4SXKP/FWgzR
	 srO3KvSux9sk4fNv1MJPFUW0nnF+Pkkb+FDUd0mZE8IWXxWZ+U4bKFtJbNuUgOvsbvaHz
	 7/DtmaHd+V8N4BUcr+wKY7ueHUdr7gDLCbfRDYKnxipP+/sLK1L0IFAYFM5Z4KTcrbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420683;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TsDcux9pPPZpIhyG6pPXq2Lh+b24whjmVLM6VzXdUHU=;
	b=N7bA+SDMD0zomSC1DOMN//nPxhwhr3E/pMREYyGVNTe7PYPEDp46Bz3QlsK9WrjJ+Bbg
	 sDwZ+erxffkx5k9a554uLnB0IyDKZ48UWrmtQ4xchmBi4Gbl0/CALUJ4NBHyQLuPxt+WV
	 G/6bjJd6gytdMu2FPrRGvLOBeF682o0V8n1DFuvC0+pChWjFP5wGYaZGLkb55/4ERY9wq
	 XrQCxz7fZVsHgTbI0/cNCfiGyv0jl3dX66ZqgHljT6zsvQFPEqr2E516SnnPzt+G7OmvT
	 OPlWL8/8kfLopUQ3517ic26utuY4U0yWVNlAo89e3pKjFTp8MTFS16rcYn4CePSQzHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=OcPneJmi;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1642606A327
	for <linux-watchdog@vger.kernel.org>; Wed, 16 Dec 2026 11:31:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1642606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=OcPneJmi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=from:to:cc:subject:date:message-id
	:mime-version:content-transfer-encoding; s=k1; bh=TsDcux9pPPZpIh
	yG6pPXq2Lh+b24whjmVLM6VzXdUHU=; b=OcPneJmiojSNQnr4i875Vyr/zGJ9BD
	pfMmvieV62Hvs5IWEoGyVxSOi99LVnurEdS6OE/SJgRxf1BIiBLDGR+hEBDmuEKT
	ZxLWBKTzYSHPrxzUJXXUy4GJo8renOA2ahPxfIMXXqfA7W/Sw9In64UFvjXFDE2x
	8opUJ0+CJtrQaGwGQWFR6UcnIat+mCgFAgzKhLhf5Y1wlSsA+gc3T0ebzc6t7Gyq
	TEwAW3A9s2dXtZq0KZ2X6DeJozIBqeLVxjXqCNsPqdiLBFo1oW/Jg3DJEUzpi4aj
	CaEdXk3sYxPo8XlRyjpOAnwvrDiGu+EbqQ2M6z5WVdFeVonIhRhhSP4g==
Received: (qmail 1024940 invoked from network); 16 Dec 2026 12:31:17 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 16 Dec 2026 12:31:17 +0100
X-UD-Smtp-Session: l3s3148p1@M+r+nL5iypsujnvj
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
Subject: [PATCH 0/2] watchdog: renesas_wwdt: add support for R-Car X5H and Gen5 SoCs
Date: Wed, 16 Dec 2026 12:31:10 +0100
Message-ID: <20261216113109.5510-4-wsa+renesas@sang-engineering.com>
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

Gen5 describes a second reset but only one clock and interrupt, so
update the binding description. The driver needs to be adapted to deal
with one interrupt only.

Tested on a Ironhide board (R-Car X5H). Regression tested on a
SparrowHawk (R-Car V4H).


Wolfram Sang (2):
  dt-bindings: watchdog: rcar-gen3-wwdt: Add R-Car X5H support
  watchdog: renesas_wwdt: add support for R-Car Gen5 SoCs

 .../watchdog/renesas,rcar-gen3-wwdt.yaml      | 27 +++++++++++++++++++
 drivers/watchdog/renesas_wwdt.c               | 22 ++++++++-------
 2 files changed, 40 insertions(+), 9 deletions(-)

-- 
2.53.0

