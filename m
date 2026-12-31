Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.127.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798723957;
	b=m5Cd/fcq2z3O0Z6EhzdvqZbX5bC5M2CEd4E/x8FvVNmMLDq1e7QeaAZCv7KoAl5h2XzR
	 awcqrlUWn1uK2Yy+3/W4R+jlx4sYTcclDy/6w2kAH07WiBzkzCMR2t6jHk3Pc7EyJ5CQY
	 /A47DPgHDp0UKz/fbE4af5U0cQMIIOowPKQ964z5xVX+gUbJSxWaSINnDfakHf+t9jaWK
	 lGXIRkYg02qukaN+lbBsyZ+4qT7473CRqKMz90DwOofpDrz60Txh4W2hhG9A1Vp+hFgMU
	 aRke/mFcxQNDAHq7cTrIvU4nOv8R+e3+JWob8Azn4yttszQRO5EASvgsGLSWPXtsEGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798723957;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=Hjb9FgoAIibpbgAynk0tK6d4rPqTswVK5pKD9kB3At4=;
	b=KkMZgUTuDiJ/lXCn5SgkmakSIuPUtw6QyU2g97MFVLuKIToik9ZLwX+MznqJcUlx+/X8
	 sAGapS2A6QDwxehkNRgS8m18/vxh/0w5p0f2MakRjVxk1LlENb25xjmQy63x34H5eZYqz
	 pRH7KGH2ZWgwj2ZZ+xFp5eDKjrZv9kdiLMXBw1PhGlFfV1neU/vBtjCsN5jkV/D2n8Sbv
	 vw/mF7pHp4qu2mis/TtmyNJOEULw9ryYrANMr0AjuY1yOTy8zoAYB0krNi+LvZ/uC1ef5
	 Mz/dvkBHIyOOXsUBN5wK5pFWQCVZ392iMS07yIxTmirrmb4EeiubJBzBuJnRpgI4PzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szelinsky.de;
	spf=pass smtp.mailfrom=szelinsky.de;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=EDAOFCpB;
	arc=none smtp.remote-ip=85.214.127.56
Received: from szelinsky.de (szelinsky.de [85.214.127.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A00D9606A31F;
	Thu, 31 Dec 2026 13:32:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A00D9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=EDAOFCpB
Received: from localhost (localhost [127.0.0.1])
	by szelinsky.de (Postfix) with ESMTP id 13E50E83507;
	Thu, 31 Dec 2026 14:32:29 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=szelinsky.de;
	s=mail; t=1798723949;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Hjb9FgoAIibpbgAynk0tK6d4rPqTswVK5pKD9kB3At4=;
	b=EDAOFCpBi01ArsVwZZ1gfdEAMHZ94ew3hfiBXlP7t27RZ9cfentr7MlrVlrAs92MDLqpol
	AyLsSy4MmgqZ7fBqDhkKCd1dco1j6wUgbWG9Mnm7bvu2fu7SdFN+u+CW0TbAcRSIHaFOtS
	UBo8ut4A1VKEudrnfZXsuJAccPv3vabVHgq53S0o9f59KVgwGyKErXvUZFxFJPq/oN7d1s
	ikKPIOLsLgJs8+2gMa+R46GrXj6ziX2Or5pCy9G1716vnVRkQ+s/F1ti9UC2S2Sme48+80
	Ms8PdDlwNFaCyKUyylwr4lkUDAvp5tVL/fZ1haZn9ApaxHk664InlASaz7uEOQ==
X-Virus-Scanned: Debian amavis at szelinsky.de
Received: from szelinsky.de ([127.0.0.1])
 by localhost (szelinsky.de [127.0.0.1]) (amavis, port 10025) with ESMTP
 id vUPA_NCrM2Oz; Thu, 31 Dec 2026 14:32:29 +0100 (CET)
Received: from p14sgen5.lanhh (dslb-088-070-183-026.088.070.pools.vodafone-ip.de [88.70.183.26])
	by szelinsky.de (Postfix) with ESMTPSA;
	Thu, 31 Dec 2026 14:32:28 +0100 (CET)
From: Carlo Szelinsky <github@szelinsky.de>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Lee Jones <lee@kernel.org>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Manuel Stocker <mensi@mensi.ch>,
	Bevan Weiss <bevan.weiss@gmail.com>,
	Markus Stockhausen <markus.stockhausen@gmx.de>,
	Jonas Jelonek <jelonek.jonas@gmail.com>,
	mfd@lists.linux.dev,
	linux-watchdog@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/5] dt-bindings: vendor-prefixes: Add Hasivo
Date: Thu, 31 Dec 2026 14:32:22 +0100
Message-ID: <20261231133222.2074014-1-github@szelinsky.de>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261231-famous-fictional-rhino-6d0eb3@quoll>
References: <20261231-famous-fictional-rhino-6d0eb3@quoll>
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

On Thu, Dec 31, 2026 at 11:38:33AM +0100, Krzysztof Kozlowski wrote:
> It seems there are multiple Hasivo entities, so which one is this? Also
> multiple domains like u-hasivo.com, hasivo.com etc...

It is Sichuan Hasivo Electronics Co., Ltd. hasivo.com, u-hasivo.com and
hasivopoe.com all belong to this one company. I will use the full name
in v2 and say so in the commit message.

Carlo
