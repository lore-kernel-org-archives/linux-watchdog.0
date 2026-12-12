Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797074366;
	b=pZW0A9o7n1ynHOnfUk7aZQqiZ41RonBZ/bim/8v6pQTBksSiQ8IsVWlBG53nbzaGCTb1
	 D3/4kQCxo9MgzfRnj/ORC3nHuddfVn0bE+6OiiR8jy7NN54cx1lhCRr8jcO8cfo3jERhu
	 fBactIP+NwBQ3gn549EyI7dFhEkKYeT+v4dhTPXYz9BKPfPACjEvVKDsPo41GAY1a+ibw
	 nTCLOBLwR26sBxvO+uW68U8QnsWwJBwO637+LZ+HKVROEJIY/HmSRamaojin2OmABRHlF
	 D7Sd/y/w2VLmiKgeu8GFFSzRDm5zeiOW/FnP59M1xcJV2Iuriuhb/ZyqoSJx5Hvi1xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797074366;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:To:
	 Cc:References:Subject:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=EEIUKO1//f/r5UN8PccKQEGPp6UdtXvvThpEIY0RWX8=;
	b=PUlPrwP3E6UdPIzA3RGBNGlL7aj5yzS6W9LCy9Djao4FEQU6xB/CYe6U0/rJZBMqaY6P
	 A/Vj1mNHkykcLHdGnaoV9znXPmMXxgsSha0JefbUyX8MXswueVbO2LJ2kPC0L4AQ2vYRS
	 Rbe/hHfga2AJqrfI/Q+pX+BYfyO4K+bnYcKQEYYeN9MqKwsmAby1KZFM8eMAvFTFUbhYL
	 AsKQVOWtfU5cDX8CwD1PyOsOFYqPIlFYETpYdgrpCHMrXZwaF8E0EoCLcbBs1rPSJ/0NW
	 fh7PEsvhVcya5ZahRFTG8MBjoeXZjBkOB8ad0xgPuKOcSIS+DKGHTETfanzJOXnL7dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b="a/tuzamo";
	arc=none smtp.remote-ip=212.227.15.4
Received: from mout.web.de (mout.web.de [212.227.15.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B6A0606A335
	for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 11:19:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B6A0606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=a/tuzamo
DKIM2-Signature:  i=1; m=1; t=1797074363;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGxpbnV4LXdhdGNoZG9nQHZnZXIua2VybmVsLm9yZz4=;
 d=web.de;
 s=s29768273:rsa-sha256:Aj/9REQqkDgCR/RNHBNQTN9z8lBt
   3wddkScrHuVBJvQ/2b2FnHSRff66Fe67L/TIlXeMLo/wuFF/oKW1Puu3aHxXvUroLl71NxXOjac
   wxKayro3XwltK/gQb6XSMdMmfIIu+yLD2jZ4SsBDnSiQ4VmltL4S4QhraQmSCORcX+6XbnQococ
   AaVbkvNDR5NnDO5tx/0CE75nhYSKSMAxsWfa7RMP/fb97lUmQ5mW6+rwaQM9GeH9Hqi3uHHjgHt
   P3sTNRZa5gwyotjfutWcaLz12iKWE5yI17+34M2tMglYxUAyr97owadcz6GVIzEv0xnx8j7JK7I
   Ehktv2Jz82tQuw==;
Message-Instance:  m=1;
 h=sha256:
   YcbHHjvb74QgQdgq/GpHM+fS2ElKK/fGgb2b6YEj4xA=:
   FP1zdEtueC7BrbtHXqyPt0BzIHrJQRzpNCzfzAYRCsY=,
  sha512:
   B35FOk2q+UfC30DYGYvgHhhkeiOoQW9RRDdxC1dPf5bmHoFrjWPLbeJAmjP0EWvOK/oHEqztFkEGhK/BWoWJmw==:
   LyCFyhuPKufEvm2sRX98rprOOtWFojpsjEvvDuKjQB317+aH9YBTzQn278Z9UyvqQw1PAeR3p2k93eXUY+pC0Q==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1797074329; x=1797679129; i=markus.elfring@web.de;
	bh=EEIUKO1//f/r5UN8PccKQEGPp6UdtXvvThpEIY0RWX8=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:References:
	 Subject:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=a/tuzamoE+xmPImlmBk89wpCK3LN/0CCN3pWowpXcnZj4W43EqXg9yF6F2xCKub6
	 w7zQZeFM7vUsF/F+kC954ev+Z4f7zd1KJoc9txYDk//qQWcqIv5frWeKPATKQYBPD
	 r5dRIzVuAIgrdgsCQV0hZ/ywQm4Nququ0YT2abcowCBnE3+Y9vPqHdV8TEKTsYD8M
	 CRQkF91afEVyBxfhKrtqvpQgLGyqjrxvhVk0VrpCkeYF4oWV8PDzqbCJxJs2q/9SE
	 Z31qFF1asT9NY1lShpkFG1Ush940mORvq5dwzdJmhyEiLnnK/0qXt9cQIxoXbzs8h
	 O3PXqxbNqrCmBDpb/A==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb005
 [213.165.67.108]) with ESMTPSA (Nemesis) id 1MLRYd-1xuHeM2Ivz-00IVT6; Sat, 12
 Dec 2026 12:18:49 +0100
Message-ID: <85479559-c822-412c-bef3-03aa3abdc782@web.de>
Date: Sat, 12 Dec 2026 12:18:37 +0100
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Rosen Penev <rosenp@gmail.com>, linux-watchdog@vger.kernel.org,
 Chris Packham <chris.packham@alliedtelesis.co.nz>,
 =?UTF-8?B?R8O8bnRlciBSw7Zjaw==?= <linux@roeck-us.net>,
 Ezequiel Garcia <ezequiel.garcia@free-electrons.com>,
 Jason Cooper <jason@lakedaemon.net>,
 Wim Van Sebroeck <wim@linux-watchdog.org>
Cc: LKML <linux-kernel@vger.kernel.org>, Wim Van Sebroeck <wim@iguana.be>
References: <20261211221604.263555-6-rosenp@gmail.com>
Subject: Re: [PATCH v3 5/5] watchdog: orion: Use devm APIs for clock and
 watchdog management
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <20261211221604.263555-6-rosenp@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:33q4xG6HWU6lOptLByb85bummHjT8RWbMDs0fsLDkEPTvX1HSES
 R9nmnl+QJBbGCn/udvKeqotJDGwfpiJ3OgaIRzWDVVC/cX7Ptsw+g/eIOB7TV1XIDXn1SGB
 p0HjRPW5jhaa7RyGstT/r1HYPs/DIIkUBq4FW53dtf4znaqQutu6DbU4a9O93T+o2v6/CEY
 oDUmUfZKEotGnrVdAVC+Q==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:vobeeaW3Ypc=;A9lyzEczh+Ody9Jqh4+myPIWF6I
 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
 lX5g0fyWYvLiZR12Lp+14/UTuAVbCOdey

=E2=80=A6
> +++ b/drivers/watchdog/orion_wdt.c
> @@ -83,16 +83,9 @@ struct orion_watchdog {
>  static int orion_wdt_clock_init(struct platform_device *pdev,
>  				struct orion_watchdog *dev)
>  {
> -	int ret;
> -
> -	dev->clk =3D clk_get(&pdev->dev, NULL);
> +	dev->clk =3D devm_clk_get_enabled(&pdev->dev, NULL);
>  	if (IS_ERR(dev->clk))
>  		return PTR_ERR(dev->clk);
> -	ret =3D clk_prepare_enable(dev->clk);
> -	if (ret) {
> -		clk_put(dev->clk);
> -		return ret;
> -	}
> =20
>  	dev->clk_rate =3D clk_get_rate(dev->clk);
>  	return 0;
=E2=80=A6

How do you think about to convert the member =E2=80=9Cclk=E2=80=9D of the =
data structure =E2=80=9Corion_watchdog=E2=80=9D
to a local variable by another update step?
https://elixir.bootlin.com/linux/v7.4-rc4/source/drivers/watchdog/orion_wd=
t.c#L70-L78

Regards,
Markus
