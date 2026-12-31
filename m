Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798702647;
	b=0xkOM6bfow0Uv0k3b3gL6PsqiBwG8P/eLCAVg2EK/R+6huoDM70oB9ZL+fh+1QLvhdwD
	 tlFtEaRlFH5miLSmi8f0AhW0lR02UKvrSP1RH8AqLeiAyYUaV8YNRHs7+FlYY2n3w3JlP
	 A+P8Vm44W2zTD3cNGl3lIeww9HeqYbpHeo1LdR+AdT/UQGmvGaxJlVCoQMidvl9gqIlFR
	 Bxd612x3rtXjDwQ1UpZgLoB5QxY+5FlTDxy3G2fnN++ZLyWIlL0X9DqkZI07+0CMzYh7U
	 LrGXHhq9N2Rp85OWwB3nis7b31MzXfUX+/GfoazwSnDGdL1QYlTXUgcS+skZ2EiRbnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798702647;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=fVUIZIo5Uhi3elQKpwC/Lktu6JaV2QmFZw9BYRw6f2I=;
	b=ppHUmpr3rbgSLhqwHyRC+g/MfmwoWEqWjhEtDFAIZzBONMNDX0qH2MWEQ7jI+d9jaF32
	 i9Ij1Xq46F98GM4SYVeZndp58gpEHMwIa3A2Ts0ZfOmbmI0diGK/RTIEcdoo1mxyFGVWQ
	 IqVDpEaAwjoyeFbuMpPIZux9C4RNj7Q5O85rP/YkAv2m48aKDMTVyWpLWFyMJEn6iMIQ0
	 zSoZ9RFgq/2BpsNZvZiApATVLMCRMYQWqit6fwl8jHrtzJBJxzBVIuhYol24aILzD6baV
	 3d1esNluM4jUPxAz7vUpHW2eSinL8LgswfUoj+g8v458/+HozJYDhVMHp1hZEOuplTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KDTj0BIp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 055EE606A31F;
	Thu, 31 Dec 2026 07:37:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KDTj0BIp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A31591F000DC;
	Thu, 31 Dec 2026 07:37:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798702646;
	bh=fVUIZIo5Uhi3elQKpwC/Lktu6JaV2QmFZw9BYRw6f2I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KDTj0BIptJtPSge2DcT500yrJfNCeLirT9OtNGwLGyYS8YnZJ2vt/THAI0ZwWg2ps
	 8QoGo5bzVyUFC2CAqtTR/FNvUL7u5bdgisNrkTn1hklkpdz3vtt6T3jh95RcqJOwSN
	 mDZ1PFR6BtXOjk797D2B2o+87kkiG7eS2w3AVNL+hu2ACX1Dpuc1eZJtvoxrpMZxi/
	 5HqGL03WgxSosAIy0r5fTo7VLRI0b7eAdiPxzCXdgylo9NWLlNb+RwVEk5F94VLPir
	 KFuCVj30anRwcAp2pHr+bfZdSNT/YA53OllmuLtkRT+jUhu/+KZInEUeWLgy1HfJMp
	 /mfyhJwHqlUZw==
Date: Thu, 31 Dec 2026 08:37:22 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Anatoliy Oleinikov <admin@wizle.tech>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>, 
	Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Robert Marko <robert.marko@sartura.hr>, linux-watchdog@vger.kernel.org, devicetree@vger.kernel.org, 
	Bartosz Golaszewski <brgl@kernel.org>
Subject: Re: [PATCH v6 1/2] dt-bindings: watchdog: gpio: Describe
 reset-enable GPIOs
Message-ID: <20261231-calm-impossible-hoatzin-aaf8d0@quoll>
References: <20261229-gpio-wdt-enable-gpios-v6-0-7a3db5772973@wizle.tech>
 <20261229-gpio-wdt-enable-gpios-v6-1-7a3db5772973@wizle.tech>
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261229-gpio-wdt-enable-gpios-v6-1-7a3db5772973@wizle.tech>

On Tue, Dec 29, 2026 at 10:11:50PM +0000, Anatoliy Oleinikov wrote:
> Some boards gate the reset output of a GPIO-fed watchdog with GPIOs: it
> resets the system only while those lines are asserted. The TPV706 on
> the TP-Link SG2218 switch needs two active-low lines.
> 
> Describe them as reset-enable-gpios. They have to stay deasserted until
> the watchdog is fed, so a gpio-hog cannot drive them.
> 
> Signed-off-by: Anatoliy Oleinikov <admin@wizle.tech>

<form letter>
This is a friendly reminder during the review process.

It looks like you received a tag and forgot to add it.

If you do not know the process, here is a short explanation:
Please add Acked-by/Reviewed-by/Tested-by tags when posting new
versions of patchset, under or above your Signed-off-by tag, unless
patch changed significantly (e.g. new properties added to the DT
bindings). Tag is "received", when provided in a message replied to you
on the mailing list. Tools like b4 can help here. However, there's no
need to repost patches *only* to add the tags. The upstream maintainer
will do that for tags received on the version they apply.

Please read:
https://elixir.bootlin.com/linux/v6.12-rc3/source/Documentation/process/submitting-patches.rst#L577

If a tag was not added on purpose, please state in the patch changelog
or cover letter why and what changed.
</form letter>

Best regards,
Krzysztof

