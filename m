Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326684;
	b=JoXXH81b61tTIKjEVw+12m07zVlvDPvcXvkKMxFMCvO++vrsJJFIN297kbRMZil8eHPX
	 13dIvlw/nEn/ssbl2fyHKRLSiEmxuJUZ/iSMJIFeZ4qCjh93ilhak9ME6HNCZ72j5FqDg
	 S9q/jmNJPZ3UqMMc8t45eu7iitVewvtX1TUia2q3f334VdtmASTA6pUv1MMn1ppeeDMAd
	 WBmBYfp3NqA9Unwdjlf6XXEslEZt+voAhH8BbNkXwMlviK9PbgEnejvamXyJ7CNKMN8PW
	 Z7VeKa/kz1cc8RsLvBDVhteWHeX/njWXVcNjUpRqczs3/UtokMowGgpYJ7LEELGr2Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326684;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Subject:From:
	 To:Cc:X-Mailer:References:In-Reply-To:X-Last-TLS-Session-Version;
	bh=VjtPZoP/g0Rq117lbnPRsnP/mrtjQnpT0JBsTFL6GNs=;
	b=TsnIpoGWC0sdMbcQGRMsQiOkCKh8qRRK678Mtg3U7jKwcXRZvd7CxlvjXzk0yzsUSS30
	 BKFFis33s+fF/aD+vxUOcz44dEVgu+t6yjdyy1jHd6vsg89ftQN6TOfWLawQMCi+ez/AN
	 3Hf87qL8keOr47zEtRN2OTIhWgCgmYqrzf7LsxFq41QC1K7JkXuXqk342gCDAz73Dp6bQ
	 lJvE8hkVoMXJYGMFWvQuWUYQ1D+bjiSFyLtr2FY0tRegcYh2iVuddZgkxcW8/sondn5j5
	 dGGpMLtBxnygN/EeNLiYX9Rmgian77yQERbF52CDQ7FiFK9MvCj3fzZc4BHW6mXqLWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Ll6TVg2v;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A292E606A31D;
	Tue, 15 Dec 2026 09:24:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A292E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Ll6TVg2v
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 06D2A4E419C2;
	Tue, 15 Dec 2026 09:24:41 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C2C5360080;
	Tue, 15 Dec 2026 09:24:40 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 1541D103C1CA1;
	Tue, 15 Dec 2026 10:24:38 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797326680; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=VjtPZoP/g0Rq117lbnPRsnP/mrtjQnpT0JBsTFL6GNs=;
	b=Ll6TVg2v5y13BPUNcqsKA8knhOrK/w5vzOlh3+GM5pxacuunRV7R9kI6n/YE/FFyRDUD53
	hvxe3r1y1XmvOmwdmU0qF3TziBxIK1UaD7K5dXJfjdtA+kVYtXX/GnieZUmo30fRQbneDr
	clkpXf9ggKsSbuEewl6ENruPfygRxyBXcvAnBq0ry5D1JA4tQ2pZB2vpvY321p0cLWrO92
	zasFtFsoMic/+U/KclxRNOnIY8zjffD4Oq+60xMH9h7xmFPHBd3HEx9uyG7nAbJOGYY/JB
	i/z+LS3TWCNY29L2s7xSyncghG34wYaIOEsimxLAGTRuINbHTw8YmwUYRDQmzA==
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
Date: Tue, 15 Dec 2026 10:24:38 +0100
Message-Id: <DNL74TCCRTI1.3FMIACOS51KBT@bootlin.com>
Subject: Re: [PATCH v5 5/5] watchdog: w83627hf_wdt: Add minute mode counting
From: "Paul Louvel" <paul.louvel@bootlin.com>
To: "Guenter Roeck" <linux@roeck-us.net>, "Paul Louvel"
 <paul.louvel@bootlin.com>, "Wim Van Sebroeck" <wim@linux-watchdog.org>
Cc: "Tzung-Bi Shih" <tzungbi@kernel.org>, <linux-watchdog@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, "Thomas Petazzoni"
 <thomas.petazzoni@bootlin.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261020-w83627hf_wdt-improvements-v5-0-90b226684fc7@bootlin.com> <20261020-w83627hf_wdt-improvements-v5-5-90b226684fc7@bootlin.com> <865349b3-77a5-406e-96e6-f8187ae112ad@roeck-us.net> <DNKIOMKAAJIK.1TPD4UJV37E4K@bootlin.com> <67048da5-16e1-4133-a7e2-c07a79f1769f@roeck-us.net>
In-Reply-To: <67048da5-16e1-4133-a7e2-c07a79f1769f@roeck-us.net>
X-Last-TLS-Session-Version: TLSv1.3

Hi Guenter,

On Mon Dec 14, 2026 at 7:33 PM CET, Guenter Roeck wrote:
> On 12/14/26 06:15, Paul Louvel wrote:
>> Hi Guenter,
>>=20
>> I am coming back on this series after a while.
>>=20
>> On Tue Oct 27, 2026 at 8:35 PM CET, Guenter Roeck wrote:
>>> On 10/20/26 01:11, Paul Louvel wrote:
>>>> @@ -526,10 +545,27 @@ static int wdt_probe(struct platform_device *pde=
v)
>>>>    	watchdog_set_nowayout(wdd, nowayout);
>>>>    	watchdog_stop_on_reboot(wdd);
>>>>   =20
>>>> +	wdt_set_timeout(wdd, wdd->timeout);
>>>> +
>>>>    	ret =3D w83627hf_init(wdd, chip);
>>>>    	if (ret)
>>>>    		return dev_err_probe(dev, ret, "failed to initialize watchdog\n")=
;
>>>>   =20
>>>> +	if (data->early_timer_val) {
>>>> +		if (early_disable) {
>>>
>>> The purpose of this flag is specifically to disable the watchdog
>>> "at module load time or kernel boot time". Moving it into the probe
>>> function would delay that and is therefore undesirable.
>>=20
>> Does it really matters here ? Because the probe function would be called
>> synchronously and immediately after calling platform_device_register_dat=
a(), so
>> the delay would be minimal.
>>=20
>> Still, I agree that the meaning of the flag is still violated because no=
w it is
>> taken into account during probe.
>>=20
>> So to fix this issue, w83627hf_init() would need to be called in the mod=
ule init
>> function? What bothers me is the wdog->timeout value that is used:
>>=20
>>   superio_outb(cr_wdt_timeout, wdog->timeout);
>>=20
>> It is validated and optionally modified by the core with
>> watchdog_init_timeout(). If it is called from the module init function, =
there is
>> no watchdog device yet.
>>=20
> A more radical possible solution: How about retiring the parameter instea=
d ?
> Ignore it and issue a warning in the probe function if set, and still set
> WDOG_HW_RUNNING if the watchdog is running.
>
> Ultimately the parameter was needed when WDOG_HW_RUNNING was not supporte=
d,
> so keeping it just for the sake of it doesn't really make much sense.
>
> Thanks,
> Guenter

Yes, I have thinked about that too, but what refrained me from doing it is =
that
users with CONFIG_WATCHDOG_HANDLE_BOOT_ENABLED disabled and the early_disab=
le
flag would loose that early refresh.

Maybe I am overdoing it.

Thanks,
--=20
Paul Louvel, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

