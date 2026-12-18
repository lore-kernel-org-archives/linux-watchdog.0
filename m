Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583656;
	b=iXEQEo1S+DdLENIjpRQO72RpGE4I5MF1q8OFghN9b/aF6gD0soh5L+NOg8rDyaXruCKg
	 UWO/hiP0CL6LtyJuNP+KKD54ahYQOWKi33BJr5lUMQXwmwWqV9hU6il6JnyMOeuQKq6x1
	 xYH8onjntt6zqQkLT4ZQBEmInLxMAyNCJ8Ptzq7lHZZTF9wIowgolJAUnrsoMHbch7jEC
	 QpuB/fpI8F+3iEltSBrN3ul/xXmP2aY61xFUCjnPKN+nGSE6vauBXvZh1/OQSWwmKF5Kv
	 M9g0vkwScIsUYUDKGC4UCYQmi44MgtZDZvCu30Yuq3HK/vsrburfmCQuN9XtYh0nd7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583656;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=aBolIUOgYhGbwms81VG1MzDjkc8r3bjERW+YjHD53dE=;
	b=H+8gX028d1uKXcE0rri75jFaOvEqolkcoRjlyDWc9+oJIlmUQDKCbNU1MsSkNhbGrrNK
	 cTn0TLW/t/1R014UP1eUUViq3Qvfqr3ZePvQYfPSPn/Be13SGnW/c7Qv8HaT3h+Ppjhb3
	 wQb2WCklHe1HTc1+d3hwitir6QYv43ib7HCwBelk46tgcqbVTszoxyHAyRLCpXOruFWSC
	 UCoUgIhg/nrl1vg0QA6u6U3HX0FrpLVbWVfDf7RU8122Y822IDRpAG5LafaUwI6UB6Nva
	 0zM8hIOom9daz7rC9SbCyltp8Lsgkk3lZv71pC3m8TDdl2Dn/QVRrbdBlG4nhtSk+yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=B2CP5xMB;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F0E0606A332
	for <linux-watchdog@vger.kernel.org>; Fri, 18 Dec 2026 08:47:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F0E0606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=B2CP5xMB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=aBol
	IUOgYhGbwms81VG1MzDjkc8r3bjERW+YjHD53dE=; b=B2CP5xMBWDWZD+6kdTkg
	0v0wGsHjbDGCg57WM3DA3zJy2/xWZ2SbeWwNPloVnu/OT1vAqLOS0Kac2KD76uSy
	QJVwVGdiCcp9dDIZP3hcovfmzXZQdnTOOZQhUKS5XHh30hwpyTmsgK0oAvi9Ecg8
	0Bq4ZkHWaW8V9aWMnXL0IIiY88zvmE1VA7Ccz1pnICOtMGQvrupk6Ddv32JULCil
	DCHgcT3pkwGf+vUmLYN5fZfmWhQL/zIeJuN/WBkmH5AQPXeytdh+xsDDUGLRMRcc
	qTBgyg9xduyPdnaQwd7pVOX3dReiDuuWPUljQ7O4xNVSfcSVa7O21D8oTMxuB4Tj
	Ng==
Received: (qmail 222554 invoked from network); 18 Dec 2026 09:47:33 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 18 Dec 2026 09:47:33 +0100
X-UD-Smtp-Session: l3s3148p1@3UQhj+RiZrwujnuQ
Date: Fri, 18 Dec 2026 09:47:33 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>
Cc: linux-renesas-soc@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Magnus Damm <magnus.damm@gmail.com>, linux-watchdog@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v2 1/2] dt-bindings: watchdog: rcar-gen3-wwdt: Add R-Car
 X5H support
Message-ID: <ayTzJTmTDQTcIoQw@shikoro>
References: <20261217114329.21153-4-wsa+renesas@sang-engineering.com>
 <20261217114329.21153-5-wsa+renesas@sang-engineering.com>
 <ea8122cb-f094-485d-a3fd-bc1f23baf626@app.fastmail.com>
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ea8122cb-f094-485d-a3fd-bc1f23baf626@app.fastmail.com>


> > Changes since v1:
> > * added tag (Thanks Krzysztof)
> 
> Seems you lost mentioning:
> * add else-branch to enforce old settings for Gen3/4

This is my numbering fu**up. The change you mentioned was from v1 to v2.
But this is v3, and its only update here from v2 is the additional tag.

