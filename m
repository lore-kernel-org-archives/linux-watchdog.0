Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583975;
	b=kNsBRTJa4U2E0a3QdiCuVzEmvI7DgUmtvm/nVm85+BBLLPLVoTs90tsY6qhEbZ5nbyHj
	 0hhWljJcvgb/9/HAmcaCrnArPJgSwv1glVS9RSxE2oQQkbzKTz5MYjlcnY2XAlCVl00Yx
	 ooulfyQuHXMaL0ZVnyQw27bvmJX5qFwunbyLEKa70rrMgXaCRsrS1cikWMJbPIEDfd8yW
	 vnfFX5OdVSvFHlVRy6dII53kA5QAu/q1I0/VqnuJ/uQ99fLg1NmFgYN35TJ88RK+Cxw+t
	 wNXMlNWysIfMOoEzdyg0Ug5frm9oED9JAwWRejBMgmlpQnFhKUeUOLjYHPXL2I9R8LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583975;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=7v/GgGwtz6jR/3WbEpW8fhPJXaOXVU8t4pUlzq0fqkM=;
	b=HmXZy9G03vZuYrKjSheKnKLRTTFKpq5/VkQW0n/zv4CIrzJSYkplIzvSJlzStP0NSiiK
	 xIxZiwH+j45Cp2EFlRUlnWEXjoup+jVPHUcOGc/LRHxLpTy5pUrejUJwMHKfcWpy6nQrG
	 JhSwC5LI4P5W+8oU0TSlwCS83eeaeMjeaS/d42sx+AnaIQGm1fWN+5XZ14P4M9K/2nj7N
	 QERwyYqjMGLX3Dn4ueAO+bzISlb04LT060J8sgWgN010CYiuxVDooqFikMjHG67CBpiYL
	 4MzI71sdIxuqEl7T2a+ZSNGfA/BB2Xm7mlmaujuVgE4Zexsq1djpBGUGjH5ty6EZvVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b="a5Z/pLNW";
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC61D606A32F
	for <linux-watchdog@vger.kernel.org>; Fri, 18 Dec 2026 08:52:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC61D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=a5Z/pLNW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=7v/G
	gGwtz6jR/3WbEpW8fhPJXaOXVU8t4pUlzq0fqkM=; b=a5Z/pLNWOmaqIOmAKfy9
	mXPJbN1ig8bJNeLiFz6ygafblebuOpYb1EthPvyRuZmmdgmXtGSORcnn2JuCSUfF
	r3NwSWdgwyAspKH8JFw6PdNQQqM8tvfGp/CmNbQMPTdDsOOuPf5yfMOO4YKvlWmU
	S6LTsktThRMWrlyzIOe4CVhah3iLpYnEONhhL7gJphqotelAmqS179EZ1gVBIFhl
	Z3DUvq2q+QTQdJMOwURTO/tTO5kpRApHOLKmlqYAO3qz8j+AG9osAEhpuXyIWWug
	/ihTfnHbjTHjXoORYFXFqfsi/idxs1f3850EugZkaO/nTJ9j6TFPvR2Pq2LenhRX
	/A==
Received: (qmail 224481 invoked from network); 18 Dec 2026 09:52:51 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 18 Dec 2026 09:52:51 +0100
X-UD-Smtp-Session: l3s3148p1@HU4KouRiWMYujnuQ
Date: Fri, 18 Dec 2026 09:52:50 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Magnus Damm <magnus.damm@gmail.com>, linux-watchdog@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org
Subject: Re: [PATCH v2 2/2] watchdog: renesas_wwdt: add support for R-Car
 Gen5 SoCs
Message-ID: <ayT0YnX_wzqL6cUj@shikoro>
References: <20261217114329.21153-4-wsa+renesas@sang-engineering.com>
 <20261217114329.21153-6-wsa+renesas@sang-engineering.com>
 <3811fc86-a7b1-45e9-9dc8-067757cd5318@app.fastmail.com>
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
In-Reply-To: <3811fc86-a7b1-45e9-9dc8-067757cd5318@app.fastmail.com>


> > Changes since v1:
> > * handled get_match_data() returning NULL
> 
> Seems you lost mentioning:
> * use match_data to distinguish not of_irq_count()

Same reason as for patch 1.

> >  	wdev = &priv->wdev;
> > +	of_data = of_device_get_match_data(dev);
> > +	if (!of_data) {
> > +		dev_warn(dev, "Unknown device. Trying minimalistic feature set\n");
> > +		of_data = &wwdt_wo_err_irq;
> 
> Do you have a use case for this?

Not much more than that returning -ENODEV renders 'driver_override'
totally useless.

> Nowadays this case is mostly triggered by fuzzers using driver_override
> and manual binding from sysfs.  Continuing here instead of returning
> -ENODEV probably means the fuzzers can report a later crash ;-)

They are probably correct then ;)

> > +	/* error_irq is routed to the ECM module instead */
> > +	{ .compatible = "renesas,rcar-gen5-wwdt", .data = &wwdt_wo_err_irq },
> 
> I am a big fan of code that doesn't need comments, so I think using
> "&wwdt_with_err_ecm" may help here.

I was thinking that the error_irq might be routed somewhere else in a
future SoC. For the driver here, this doesn't make a difference where it
is routed to. So, I think this generic approach is more future-proof.

> >  	{ /* sentinel */ }
> >  };
> >  MODULE_DEVICE_TABLE(of, renesas_wwdt_ids);
> 
> Regardless:
> Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>

Thanks!

