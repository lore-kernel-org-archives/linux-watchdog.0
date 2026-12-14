Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797257713;
	b=ZbMeaIy548nQ7W/UnmG6TtEiquo5Gu/a5Js37BLaDHwVPIrWXshed+J/mryL23nP3Z17
	 Td//ctvf1cLNUEl8+IPrQ/8WhDumFQlg2nlwtMcFdVH1wnPO6LlRG9s9eZzcyL2F1E4UK
	 Z0rEPsDuwO/9pQQD5HBuRriYc1frNQnTF1PUDauHp78q1iC+FmOWvN6LG37/76g4h32+I
	 HbVwSkF6j0Aj3CQXAo3LzIRsshk8JwZLuB9SXBjhb2jkEqWNLDySoZJCrgz9R01iZnSyR
	 QQu6nD5XWoOjL0hHQtYJBeXcqeaz4LKFbQ4rnx5ZNU/3pWW/VgxW69J0knzWEWpWecw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257713;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Content-Type:
	 Date:Message-Id:Subject:From:To:Cc:Mime-Version:
	 Content-Transfer-Encoding:X-Mailer:References:In-Reply-To:
	 X-Last-TLS-Session-Version;
	bh=ADOIuE+fPeSDz+rsxLgvJ9Xv7qEER4yPOpk0yXT5WzQ=;
	b=IyuD7+zM6XSozepEklH+colRzgVIKhDcDdXLQlG0AyTeYq1S86uTgsm4zLgEKHgzDv0j
	 Uy94LrqRUB2LTza0KWRLyuae/YO6LiSZ/8x8l2MD2CB0ceEl5y/hot3k9aNCCRwbiNYGK
	 UOrKxeLXel9lbPkxWKhELe3pMEhM84VGCfEJBjLv5DQ5+FfgFBy9QK5rhyFDtpXd4sRqr
	 gH22lLUESwuIVLvGqPdLpvNoVtP5+4BYQgvAEPMOnvgp3OtnoXxry2GT++3JFjhOupIxc
	 YJCosvMoH2ZSty3blVYIReTfb3iaY3r2vQUFW8HuqRKrgbIM/yZVM2EMubwOd3YTdWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=wHMtbuqP;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFBAC606A327
	for <linux-watchdog@vger.kernel.org>; Mon, 14 Dec 2026 14:15:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFBAC606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=wHMtbuqP
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 3D41D4E419B0;
	Mon, 14 Dec 2026 14:15:10 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id EC5FA60223;
	Mon, 14 Dec 2026 14:15:09 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id D9FB811ED2DED;
	Mon, 14 Dec 2026 15:15:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797257705; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=ADOIuE+fPeSDz+rsxLgvJ9Xv7qEER4yPOpk0yXT5WzQ=;
	b=wHMtbuqP3rq+dBZc+xu9iToxmwNN7hgMpSX8Rx+zL94zK7MAjuaPl2orZFRxxRgLWuPAtY
	6zkLhOwFRJ8VtFY4boD8pPDKmL2QuozQVyHNZRQH12XvOjYnp8CJ9tImnbpUtQ15hrqodx
	x+mIFJX6zd6y6Pa1apcshTlVDOjK7VaGpy9dpA1CezRWdKI6LDUGuzC+JVTcsQGQ+g6wQS
	AY8neB+9Etkbu7SQZaRmc9ExWjzqNJHV+wBQ9gt6hEiSz/sJyhKZwCSFZUlO0W5aMViKyY
	hwHqT9JGiHKOZNAl8GaQhntUBzev4QnmzHDxYMrFVa7LHRpDfEMO/xPMkIzS5Q==
Content-Type: text/plain; charset=UTF-8
Date: Mon, 14 Dec 2026 15:15:03 +0100
Message-Id: <DNKIOMKAAJIK.1TPD4UJV37E4K@bootlin.com>
Subject: Re: [PATCH v5 5/5] watchdog: w83627hf_wdt: Add minute mode counting
From: "Paul Louvel" <paul.louvel@bootlin.com>
To: "Guenter Roeck" <linux@roeck-us.net>, "Paul Louvel"
 <paul.louvel@bootlin.com>, "Wim Van Sebroeck" <wim@linux-watchdog.org>
Cc: "Tzung-Bi Shih" <tzungbi@kernel.org>, <linux-watchdog@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, "Thomas Petazzoni"
 <thomas.petazzoni@bootlin.com>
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
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261020-w83627hf_wdt-improvements-v5-0-90b226684fc7@bootlin.com> <20261020-w83627hf_wdt-improvements-v5-5-90b226684fc7@bootlin.com> <865349b3-77a5-406e-96e6-f8187ae112ad@roeck-us.net>
In-Reply-To: <865349b3-77a5-406e-96e6-f8187ae112ad@roeck-us.net>
X-Last-TLS-Session-Version: TLSv1.3

Hi Guenter,

I am coming back on this series after a while.

On Tue Oct 27, 2026 at 8:35 PM CET, Guenter Roeck wrote:
> On 10/20/26 01:11, Paul Louvel wrote:
>> @@ -526,10 +545,27 @@ static int wdt_probe(struct platform_device *pdev)
>>   	watchdog_set_nowayout(wdd, nowayout);
>>   	watchdog_stop_on_reboot(wdd);
>>  =20
>> +	wdt_set_timeout(wdd, wdd->timeout);
>> +
>>   	ret =3D w83627hf_init(wdd, chip);
>>   	if (ret)
>>   		return dev_err_probe(dev, ret, "failed to initialize watchdog\n");
>>  =20
>> +	if (data->early_timer_val) {
>> +		if (early_disable) {
>
> The purpose of this flag is specifically to disable the watchdog
> "at module load time or kernel boot time". Moving it into the probe
> function would delay that and is therefore undesirable.

Does it really matters here ? Because the probe function would be called
synchronously and immediately after calling platform_device_register_data()=
, so
the delay would be minimal.

Still, I agree that the meaning of the flag is still violated because now i=
t is
taken into account during probe.

So to fix this issue, w83627hf_init() would need to be called in the module=
 init
function? What bothers me is the wdog->timeout value that is used:

 superio_outb(cr_wdt_timeout, wdog->timeout);

It is validated and optionally modified by the core with
watchdog_init_timeout(). If it is called from the module init function, the=
re is
no watchdog device yet.

Thanks,
--=20
Paul Louvel, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

