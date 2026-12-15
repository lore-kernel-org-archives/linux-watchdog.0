Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375481;
	b=fRP73+mMVcUModeRylDFU+RnziGt1SMtoGDzr/5crIodODGwwtFfJ/YcD77zki9WDo9J
	 M49GMTCIyBOt9kycnxOC349VdU6W1iUT1yQDf58EGwg2+KA5sgbFau/6ECPYGD1OI+B+7
	 GJTwJ+uZQzIpPUIrN3a6JPESXOdricv1oRhPrVAsBhsGRVhJ6IBfvsb2OeLPv5bSnrJ9y
	 Xa4xWWFMSsdp0znoc1YR9vKt2HMksv1cHaV47Jr2UUGSHqBho1vRE5UV3zUnGSawGbSiS
	 JObjoEyOiaVFUstdFlloHWSJKzT1AmLToU93jkTz8ACqwuei6m/cDx9S+TJQauMLI3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375481;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:X-Mailer:References:In-Reply-To:X-Last-TLS-Session-Version;
	bh=vNOtch7uwydcV9RTzP5VbY/Af5UtrnMvZIUp3SMTKVQ=;
	b=KnBJQB7BGFFXAH7V0mRzRS7zNK/oSonLxsNtA7l+E8mvdAYj+qwpurBucqum3rAhEk17
	 xPPYIhv7sH1W9w6+JXo+kbZWhINXGetzVX5+WouK52BwuPoMHshwmqg5c0D6VEhW3+yOG
	 asYbA2q+aDng/0Z+2O15N5NHW3rzTzUn4m8mSUTvAv0NulO/ej0xKlPAm15IL3R6Hwz/k
	 O0svFuYhx3bIPxRdh1cgWFttMa1tFFXFC6JuJHE43z4dTJRUUz+FwQOHlb+fDw6YMjvxE
	 5RJiyUS2dTfjvZPoAY0a9z5KWq7mHS2F911zxQuE7YNYfVlZJ+j3s/rMV0pSiGEmIcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="evHfSvM/";
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A443F606A31D
	for <linux-watchdog@vger.kernel.org>; Tue, 15 Dec 2026 22:57:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A443F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=evHfSvM/
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id AA1154E419C8;
	Tue, 15 Dec 2026 22:57:57 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 67E3C60498;
	Tue, 15 Dec 2026 22:57:57 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 0D54D103C1D99;
	Tue, 15 Dec 2026 23:57:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797375472; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=vNOtch7uwydcV9RTzP5VbY/Af5UtrnMvZIUp3SMTKVQ=;
	b=evHfSvM/KfZJkZCOvNTFsfXyuhFphzq6pEJocApGxnPNDaOZKMt/GpAzTEOCVqCK4SzPTD
	zpg1Rmmpdqag9p5Ajj77YY0MXbfBjFres3C3qjD3iYyS+xXq0mTx8Dc8n6GRNdx3Ovoeta
	KIrXAuSoeTVIcx5DTIKLju6IEKVfukftSvJcKIcRGQAOe37Oh9nagA46XwtvchoVuoYkMM
	nswDfoyOPwqhk3ouOOpZK9y/ag/l76Vy4Wf8eJBk15xVnzUZf3dTwCGRTFc92yiHNjHGvL
	hKVvPg3eqJpaFovMYC5z5MN3eOiJaEll1y9aA3qoIs3on0m5Bh+aNFtYUPvYHw==
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 23:57:50 +0100
Message-Id: <DNLOFG7G2KTB.UPO5VYSML6FO@bootlin.com>
Cc: <linux-watchdog@vger.kernel.org>
Subject: Re: [PATCH v6 5/6] watchdog: w83627hf_wdt: Remove manual watchdog
 refresh
From: "Paul Louvel" <paul.louvel@bootlin.com>
To: "Guenter Roeck" <linux@roeck-us.net>, <sashiko-reviews@lists.linux.dev>,
 "Paul Louvel" <paul.louvel@bootlin.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261215-w83627hf_wdt-improvements-v6-0-5c8f4498d1aa@bootlin.com> <20261215-w83627hf_wdt-improvements-v6-5-5c8f4498d1aa@bootlin.com> <sashiko-outbox-271079@kernel.org> <ae11c167-bc3f-485f-8ceb-dcf943b9b285@roeck-us.net>
In-Reply-To: <ae11c167-bc3f-485f-8ceb-dcf943b9b285@roeck-us.net>
X-Last-TLS-Session-Version: TLSv1.3

On Tue Dec 15, 2026 at 6:05 PM CET, Guenter Roeck wrote:
> Sorry, I guess I wasn't clear enough with my suggestion.
>
> The idea was to keep the module parameter but not use it and
> instead display a warning if it is set (possibly only if
> HANDLE_BOOT_ENABLED is disabled).
>

After re-reading your reply, your suggestion was clear. I skimmed it too
quickly.

Thanks,
--=20
Paul Louvel, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

