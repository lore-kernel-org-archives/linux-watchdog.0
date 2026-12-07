Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796634699;
	b=x75o4AswE3+/IJ6wibmiI5XNc3S8BmXreVJrkLMtBhBBYijw9MftndFwhEhlLRITxidc
	 d2ROTAn7pF/VPqcmUpV84M5pR3iXhJfJ/nBTkiYwItS5sorh2ePw/k+eYwQKNDGscs/mV
	 sQs4BVO8/LKEw8Y5n0NCEDo8sHjCFCROy1gFeFl/ubEmtLIQw47uWGCd4KKuXD6pE/aYG
	 YYz1ZQWvYRVSOgZNliPWU9ZBDgkqx/mTP1kG8YLhjqy2UZd9Be9GOC8Ef0DzoGvvjc9sS
	 dvqxwSDXzXpyfFa9/un3uK3DvpmhuUUN/gq6rfnDe6DmYz+U/qzcJTQxJi60G2yIEzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634699;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EZMidlWYdtQS6+Vw0nPiniZVkC1bZGJqhxe7/uoXjsg=;
	b=nWEjmnpJbw/G76WMBke7TKjsWmRCB5kZyoW3o3YVDsZo+V0zYIVP9evWEF6QdZ2DDNF3
	 VGzqmCF453rGDmRKMECrU27kJuzRVfg7kmtvyqavUMXD+Z7KG2fmCHOniPoptbjLdHswO
	 iZdnmNIgYontRErRCwfINkUP6dXDySlmfUMtvVs/PNnUk4bs+ZLgaY6X2tTrvD+MPNYUa
	 TYBc/5qBpH6j76pNNWgmUhx3SoOkz/dNFlIbreYTw4vbfJg3WCEJ8B6bxAgYL1tN98sG7
	 gSppI34uUPg9JESORdoXtF20vXlgKw4zh5520xGoQ849lO60pzb1drUT7HpLfi63TsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b="BAk7TO/Q";
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12379606A321
	for <linux-watchdog@vger.kernel.org>; Mon,  7 Dec 2026 09:11:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12379606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=BAk7TO/Q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=from:to:cc:subject:date:message-id
	:mime-version:content-transfer-encoding; s=k1; bh=EZMidlWYdtQS6+
	Vw0nPiniZVkC1bZGJqhxe7/uoXjsg=; b=BAk7TO/Q2UaQvwFtec2hAhDlk5Y0lq
	5mufCDH3qSwIW1ATLmLuR6g/rIXmGC/mXzZXMt7uXRhQlHrQ/LOWlekysQO5HDh2
	wo5eHRrcWu+ltzJ79eZP+0Y5rAi4IrP0r7Il/lxwVLwqaremkkjeVw+8VHaPo9i8
	paMAwz5s7mKAzCHGl5sqIEO0Qj1w36AwaL3Vjt7k/2r6zYJSTUAAoHNCcNznR8Ta
	C8s1MqEXsGNJHgcJLhlUiQ6RxHkZ13DKv8bKGT5FT9gYXnnaYzJVfIxfFNMI837h
	OjFUrUAi2oLtlTMnVfVYaQu9Z82ZU3amBAJmcFVh0OJ7/o9NXme0aHjw==
Received: (qmail 1820510 invoked from network); 7 Dec 2026 10:11:36 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 7 Dec 2026 10:11:36 +0100
X-UD-Smtp-Session: l3s3148p1@i9LfnAdiht8ujns0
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
Subject: [PATCH v2 0/2] watchdog: renesas_wdt: add support for R-Car X5H and Gen5 SoCs
Date: Mon,  7 Dec 2026 10:11:27 +0100
Message-ID: <20261207091127.6862-4-wsa+renesas@sang-engineering.com>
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

Changes since v1:
* added tags (Thanks, Geert and Krzysztof!)
* added commit msg to patch 2

Up to now, no further differences are known, so adding support for R-Car
X5H and Gen5 in general is pretty straightforward.

Thanks and happy hacking!


Wolfram Sang (2):
  dt-bindings: watchdog: renesas,wdt: Add R-Car X5H support
  watchdog: renesas_wdt: Add R-Car Gen5 support

 Documentation/devicetree/bindings/watchdog/renesas,wdt.yaml | 5 +++++
 drivers/watchdog/renesas_wdt.c                              | 1 +
 2 files changed, 6 insertions(+)

-- 
2.53.0

