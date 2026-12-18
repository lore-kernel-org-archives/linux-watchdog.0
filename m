Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797626299;
	b=1SH2RnOpUPy7BOILFybe04H/V9lboji76vYqfHTUA/XyCaQzS0X+6w1jd6XoY4sTPszU
	 VR3L4Uf7v94fPnugUwCj3XoK69MFmSWLWCuJxwRVD0HyR5I29BzkluGB8mMI7wyw+4tcs
	 Wgfx9q+6C8j1OIub5nx8MUpyPEUBp2Vtj8tTpk4oKAX1zDzyzDUDSmoGfggopHXEQVktC
	 ZutOd4trk1vq9UcrDcFkp4Lj7o1SlnubCxiP6jM21rfkPdfsoHjJTAQlZuEnwoD2HyqP3
	 jOM2bJC7Suj05xFssVwBWpkaP3w/Tsg6KMJ7yjQ+O3Yo3PfuicFGw9CIpP9UzNF5NHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797626299;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:X-Mailer:References:In-Reply-To:X-Last-TLS-Session-Version;
	bh=uiwOsM/WjHHuS2aT9bKRulk7/kLt/QtgKNFJ04rF25s=;
	b=yvQ89rqWLEzIKVL5UMLM6jtT4z4JDRvRLWFMI40ZMwQl/kcL1C7EpCr3kQedz7Z37IRU
	 oxOENecrcLAG3BKuZf3Q6HWlQ/Z4UfR5cszkmVvZsmMXxSaXGP2zoS8a1kfxhNZggHqzx
	 sN705qb/KH+7XRLOfqrRZ7aTHJekIQnjee9ZMHzbwT3v1COAYIjEkk6BXSqU9fzz2ELBf
	 OYPwb4EQly3tsTwSCDZKzw6VMZ534NpAnCfzHkGgX7dEtobbUezxRmdBlMJtOUl73KRgi
	 o8HcRYDesEv8jDWQVwXpU2lMvb4dVTgON0/o38BPgb2AFFIQh8YRe6IhD+nodqULX5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="UzoUY/3N";
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6073E606A32D
	for <linux-watchdog@vger.kernel.org>; Fri, 18 Dec 2026 20:38:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6073E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=UzoUY/3N
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id CA8181A1B34
	for <linux-watchdog@vger.kernel.org>; Fri, 18 Dec 2026 20:38:15 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 9845E6044E;
	Fri, 18 Dec 2026 20:38:15 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 468DD103C172F;
	Fri, 18 Dec 2026 21:38:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797626291; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=uiwOsM/WjHHuS2aT9bKRulk7/kLt/QtgKNFJ04rF25s=;
	b=UzoUY/3NHIVCbIeJfW09AHR2g/DL2QttCwzF3B5FYdNIN4YncmdyfAnIEkCmSMNVgcl5Ot
	6FBpcLfV0YMQd9yQxFtYqPOApTG0mJ6rADUI4SyUswcaQN1OCaosfPDSqT7AR/LUBTnH/u
	TfpRwG73ay9pvPd8V1OmdN2XTgd9bmyKXJOodIHpLbt9KZ4tvOMq/FdDP9h9tYbw5fk6Vk
	+Bzls09OdRuFzTgD72vGzINhKI2T1p4bES8xC1kYsn78RIkV58AjHIEFh4nMkbxmmWZSpb
	ht0wa+PFD/CtYtVIeS31G/cD367UIURqN4ap+APcqWYvrmS4uBU67s2mCh1img==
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
Date: Fri, 18 Dec 2026 21:38:07 +0100
Message-Id: <DNO5C3XGIT0I.T4OTRMZPE2LV@bootlin.com>
Cc: <linux-watchdog@vger.kernel.org>
Subject: Re: [PATCH v6 5/6] watchdog: w83627hf_wdt: Remove manual watchdog
 refresh
From: "Paul Louvel" <paul.louvel@bootlin.com>
To: "Guenter Roeck" <linux@roeck-us.net>, <sashiko-reviews@lists.linux.dev>,
 "Paul Louvel" <paul.louvel@bootlin.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261215-w83627hf_wdt-improvements-v6-0-5c8f4498d1aa@bootlin.com> <20261215-w83627hf_wdt-improvements-v6-5-5c8f4498d1aa@bootlin.com> <sashiko-outbox-271079@kernel.org> <ae11c167-bc3f-485f-8ceb-dcf943b9b285@roeck-us.net> <9a3d6c83-171a-40b8-ab2d-a4631941f766@roeck-us.net>
In-Reply-To: <9a3d6c83-171a-40b8-ab2d-a4631941f766@roeck-us.net>
X-Last-TLS-Session-Version: TLSv1.3

Hi Guenter,

On Tue Dec 15, 2026 at 6:13 PM CET, Guenter Roeck wrote:
> On 12/15/26 09:05, Guenter Roeck wrote:
>>=20
>> Sorry, I guess I wasn't clear enough with my suggestion.
>>=20
>> The idea was to keep the module parameter but not use it and
>> instead display a warning if it is set (possibly only if
>> HANDLE_BOOT_ENABLED is disabled).
>>=20
>
> Maybe just something like
>
> 	if (early_disable && !IS_ENABLED(CONFIG_WATCHDOG_HANDLE_BOOT_ENABLED)) {
> 		pr_warn("The early_disable module parameter is obsolete and no longer s=
upported.\n");
> 		pr_warn("Please enable CONFIG_WATCHDOG_HANDLE_BOOT_ENABLED in your conf=
iguration.\n");
> 	}
>
> in the init function.

Hum, since 'handle_boot_enabled' can be modified via a module parameter thi=
s
won't be accurate:

  CONFIG_WATCHDOG_HANDLE_BOOT_ENABLED=3Dy but watchdog.handle_boot_enabled=
=3D0

Only way I see is to add a small helper in the core to return the value of =
the
static variable 'handle_boot_enabled'.

Best regards,
--=20
Paul Louvel, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

