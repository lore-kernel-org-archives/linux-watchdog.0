Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349028;
	b=XLzUHHFw9UH2VxsxFFXQCJ4dXvGIddbHHVi33R9DfBBUqgIBbgGFUFMjga+rckjHebHI
	 /DRFa/rZZVksxHXFAAIDgZbwpAEsqRGZjp530Hgu8ZR5WrjJhUf66mu/E59N1qI49P1l8
	 YRXRloaowP2AY4g92sppTTB3HydTKfu+h2sr/rjhFlPzLXo71RtkRX+bte/4KZyOCMb+u
	 eEpwgvyDWM/OykBrQXqbzrb+VOxfnCHNe85kXzQn2lMLOvIjbFEybC2JXmyCeOA0DecF7
	 4GVN8F4ImD5xU5EXHR929WNbY1ODNwC5E315Yaolvn8rsbGZ8OBPlJIasv9/35EDkKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349028;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=qWCXkEpMkfFhZ3c3pd3yaH8eHG9up96WJtIGzJBaTGE=;
	b=Oc1GZoOUs5mNHozU8FUeKY9aFetZdu0LZ0X1FsWWlZjLmxnxtQtMDKtxD2ASr49NJNID
	 ruNWypZT0EvNTbME0q5AMGDxUTsbk/oZlpzJryYPAet2r6aOcBHCWyZ4jRnqStjA1Yu0Y
	 DE5zvaLnK5KFfvg1KA2xOM216rcZaIotYn4sZxILlO8dfiT6J+xZprH0FFUk4U4xH17ti
	 8OJ18lYQlEVFfFI7o5KPUSt0jlzo2AqsyDRRODyty02kuFqcHqmDDgP4ZRJiLkGQMFmCZ
	 PcdwEnckVfr/xK8pKZl2R6qMViAdq6BiuDabmmz7OTfR9OI30Wd7NWZ8+XBeRPzsgZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=RkAZhdFM;
	arc=none smtp.remote-ip=35.89.44.37
Received: from omta38.uswest2.a.cloudfilter.net (omta38.uswest2.a.cloudfilter.net [35.89.44.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAF04606A321
	for <linux-watchdog@vger.kernel.org>; Tue, 15 Dec 2026 15:37:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAF04606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=RkAZhdFM
Received: from eig-obgw-6001b.ext.cloudfilter.net ([10.0.30.143])
	by cmsmtp with ESMTPS
	id dSkxxqpgHVK9UdUaRxvkb8; Tue, 15 Dec 2026 15:37:07 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id dUaQx1EgTqJ31dUaQxTvog; Tue, 15 Dec 2026 15:37:07 +0000
X-Authority-Analysis: v=2.4 cv=X5VSKHTe c=1 sm=1 tr=0 ts=6b215ea3
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10
 a=v2_CzakI-DRcYXprdukA:9 a=QEXdDO2ut3YA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=qWCXkEpMkfFhZ3c3pd3yaH8eHG9up96WJtIGzJBaTGE=; b=RkAZhdFMjJMC
	Vg/j6P7HZpDASEUh0q1xf5t2ibhPZkFebvqtZlWdWPKPn9gmM+Nj2QU4u0dMMyYDbUVcFD6FALhAT
	SACW5N3DHKEOjTmHl/hHPj2YcuOlNRF5fEUyaQGGbw7y0+W4BFbHD+aVXJUPPbtErWfimKW4YCMkN
	Hc86LMoDwBgojUctPCElQibFgT22WqIo/Rvw40TqrCfGQfKtzxX/hXANAaD2y2zmR3jkgOIyIs1gI
	zJGLRPxPMvG7ewN/05zhBxDL6O6K2+pkYq2ffLmJY39piYLJr+wIyu0CCkoPPi1uqHbsvD83ANTqY
	x5dQp5AURMtCKl+gTLoJ/g==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:40324)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xdUaP-00000000KYj-0Yu1;
	Tue, 15 Dec 2026 21:07:05 +0530
Message-ID: <ae43e4fc-ee40-42fb-b58a-a253fe2c040e@roeck-us.net>
Date: Tue, 15 Dec 2026 07:37:02 -0800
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
Subject: Re: [PATCH v5 5/5] watchdog: w83627hf_wdt: Add minute mode counting
To: Paul Louvel <paul.louvel@bootlin.com>,
 Wim Van Sebroeck <wim@linux-watchdog.org>
Cc: Tzung-Bi Shih <tzungbi@kernel.org>, linux-watchdog@vger.kernel.org,
 linux-kernel@vger.kernel.org, Thomas Petazzoni <thomas.petazzoni@bootlin.com>
References: <20261020-w83627hf_wdt-improvements-v5-0-90b226684fc7@bootlin.com>
 <20261020-w83627hf_wdt-improvements-v5-5-90b226684fc7@bootlin.com>
 <865349b3-77a5-406e-96e6-f8187ae112ad@roeck-us.net>
 <DNKIOMKAAJIK.1TPD4UJV37E4K@bootlin.com>
 <67048da5-16e1-4133-a7e2-c07a79f1769f@roeck-us.net>
 <DNL74TCCRTI1.3FMIACOS51KBT@bootlin.com>
Content-Language: en-US
From: Guenter Roeck <linux@roeck-us.net>
Autocrypt: addr=linux@roeck-us.net; keydata=
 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
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <DNL74TCCRTI1.3FMIACOS51KBT@bootlin.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xdUaP-00000000KYj-0Yu1
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:40324
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 9
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfM1piW2lscGYPLRZIcMe+eK6dmAq3Hh9H21iHF7R0DZJJXl+NjYHL7wWz0XFdguncawiRW4YpaQlAwWjh5y5or8H8h5lZK8tQsGdQ8GsIOpnM91JyG8k
 SZTecDj3JNyhISHkzQgOZ+7KMqflq9Lt9QcbNqAKJdXJP/+QzS5DWNwmCZahOp4yLYzUZvV5BaT9SC9PSBMfk0jCtD+VKjnfN1THjXtuw3Jo9KaNiUSbO5B1

On 12/15/26 01:24, Paul Louvel wrote:
> Hi Guenter,
> 
> On Mon Dec 14, 2026 at 7:33 PM CET, Guenter Roeck wrote:
>> On 12/14/26 06:15, Paul Louvel wrote:
>>> Hi Guenter,
>>>
>>> I am coming back on this series after a while.
>>>
>>> On Tue Oct 27, 2026 at 8:35 PM CET, Guenter Roeck wrote:
>>>> On 10/20/26 01:11, Paul Louvel wrote:
>>>>> @@ -526,10 +545,27 @@ static int wdt_probe(struct platform_device *pdev)
>>>>>     	watchdog_set_nowayout(wdd, nowayout);
>>>>>     	watchdog_stop_on_reboot(wdd);
>>>>>     
>>>>> +	wdt_set_timeout(wdd, wdd->timeout);
>>>>> +
>>>>>     	ret = w83627hf_init(wdd, chip);
>>>>>     	if (ret)
>>>>>     		return dev_err_probe(dev, ret, "failed to initialize watchdog\n");
>>>>>     
>>>>> +	if (data->early_timer_val) {
>>>>> +		if (early_disable) {
>>>>
>>>> The purpose of this flag is specifically to disable the watchdog
>>>> "at module load time or kernel boot time". Moving it into the probe
>>>> function would delay that and is therefore undesirable.
>>>
>>> Does it really matters here ? Because the probe function would be called
>>> synchronously and immediately after calling platform_device_register_data(), so
>>> the delay would be minimal.
>>>
>>> Still, I agree that the meaning of the flag is still violated because now it is
>>> taken into account during probe.
>>>
>>> So to fix this issue, w83627hf_init() would need to be called in the module init
>>> function? What bothers me is the wdog->timeout value that is used:
>>>
>>>    superio_outb(cr_wdt_timeout, wdog->timeout);
>>>
>>> It is validated and optionally modified by the core with
>>> watchdog_init_timeout(). If it is called from the module init function, there is
>>> no watchdog device yet.
>>>
>> A more radical possible solution: How about retiring the parameter instead ?
>> Ignore it and issue a warning in the probe function if set, and still set
>> WDOG_HW_RUNNING if the watchdog is running.
>>
>> Ultimately the parameter was needed when WDOG_HW_RUNNING was not supported,
>> so keeping it just for the sake of it doesn't really make much sense.
>>
>> Thanks,
>> Guenter
> 
> Yes, I have thinked about that too, but what refrained me from doing it is that
> users with CONFIG_WATCHDOG_HANDLE_BOOT_ENABLED disabled and the early_disable
> flag would loose that early refresh.
> 
> Maybe I am overdoing it.
> 
I fail to see why it would make sense to have the watchdog enabled by the BIOS
just to disable it in probe, while at the same time preventing the kernel to
handle the situation. CONFIG_WATCHDOG_HANDLE_BOOT_ENABLED is set by default,
so one would have to explicitly disable it and then set early_disable to deal
with the consequences. Let's just try and see if anyone complains. I am looking
forward to the explanation why CONFIG_WATCHDOG_HANDLE_BOOT_ENABLED=n together
with early_disable would be needed.

Thanks,
Guenter

