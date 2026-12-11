Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797018566;
	b=tsaHHnMPfBrVxwcHddUz6wJUTKaL94ShPzLt7c2V3TGDYe3rYjp0TD2MBI61/I7pJH5a
	 KejAekm/qZ8nxOCCvAiuK/v/XGhd1CZ6bA1FLnKqQSuzyEBM7Z29BZlmbDQTCj9lPhi6+
	 QKdVtDs6VyYULLpfolOEhG0jR+6A4jj4SxopZXMnOG1C1mgLoLLb8iK+edAQWEDoFoUEL
	 I2a7pzR+uhuQgTkzVJObDsoakO2uTuXuh3iFGsmCSx1aBi7QZvMbA7OH9le6zw0l5h8sw
	 qxn3WbXMORSykPHcgqN5Fowm/5WEplL94/trgmNn1NSOnDRtDqDiRM9EVWA+Qhia77w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797018566;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=c+1MEfEwws+jMmKvkG2iIHWzTApxZf7y8LJ6hOMeAFg=;
	b=yTxJbPMmAo7cbgsGowGr1UZmwwwlDh9uue73N4ikEnymQpKwSUlObKkDlnI4Qod7G72G
	 kFYnRND92cNIrLkNXhSDoi+yGahaprFAO80A2TnyEuRhp0ONIhV0l0FB8Fe+030GMboTE
	 L4HvUayjsWfeCbHVZp5DwySzQd89Ux8c/uvBQpSY3L2OvixlyTGRchzThZCC0rVa6d9r6
	 ew9FBI/7Pp0gSHl+c5Qix9L66aXeLb0WBPFUOO6MoKFddqhNsYTFbBEJQQpbgFBrVrJ9y
	 7DM+DgTQVBygVBw3mfEuBKFQk6rI+hDKf7c8TYMAvDNl5MBksiv3DzjXjYAMPlu9XjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=gMFIxmal;
	arc=none smtp.remote-ip=44.202.169.35
Received: from omta036.useast.a.cloudfilter.net (omta036.useast.a.cloudfilter.net [44.202.169.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93126606A31A
	for <linux-watchdog@vger.kernel.org>; Fri, 11 Dec 2026 19:49:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93126606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=gMFIxmal
Received: from eig-obgw-6003b.ext.cloudfilter.net ([10.0.30.175])
	by cmsmtp with ESMTPS
	id bzutxXPle4vCDc6cOxkub2; Fri, 11 Dec 2026 19:49:25 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id c6cNxabtUXduOc6cNxMzc0; Fri, 11 Dec 2026 19:49:24 +0000
X-Authority-Analysis: v=2.4 cv=Xe2JzJ55 c=1 sm=1 tr=0 ts=6b1c53c4
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=RyFJnjLf1hvmk1Kyv3gA:9 a=QEXdDO2ut3YA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=c+1MEfEwws+jMmKvkG2iIHWzTApxZf7y8LJ6hOMeAFg=; b=gMFIxmalN45B
	t8VWeMyM44P/eFmA6DuIbxneuDCiRYt+vmOVviIOh4/wkE4hbmzfREI/x51LSzIYe13cYDJlM+x4D
	4L2M+kBYl2hrezy1ykW/8EoW/J6htLh9RoKnRgisK844968Iw5dgnzAAvj/fNJ9zPt3bFEMl07wAA
	J1rZsJtWb6tVExMDBTORJ1PYF/QJLBc5l21N9FTCB/6i2o2wKrRqO5Tehr2CWr35rLV/xzB29KF5o
	hYDqFY3mSqnO+cv359/ypz01oVtTBUXLg8lNmf94un/mbjIGV6gam7By5LDCx0w2SAx3x7I07cklf
	pnVAVWXCIR+qqflXTs9Krw==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:42570)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xc6cN-00000004Gj4-1ulx;
	Sat, 12 Dec 2026 01:19:23 +0530
Message-ID: <54b3b939-22e0-4a8c-ad0f-bac78a837878@roeck-us.net>
Date: Fri, 11 Dec 2026 11:49:21 -0800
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
Subject: Re: [PATCH v2 2/2] watchdog: gpio: Support enable GPIOs
To: sashiko-reviews@lists.linux.dev, Anatoliy Oleinikov <admin@wizle.tech>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
 linux-watchdog@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261211-gpio-wdt-enable-gpios-v2-0-1062e1611115@wizle.tech>
 <20261211-gpio-wdt-enable-gpios-v2-2-1062e1611115@wizle.tech>
 <sashiko-outbox-264157@kernel.org>
Content-Language: en-US
From: Guenter Roeck <linux@roeck-us.net>
Autocrypt: addr=linux@roeck-us.net; keydata=
 xsFNBE6H1WcBEACu6jIcw5kZ5dGeJ7E7B2uweQR/4FGxH10/H1O1+ApmcQ9i87XdZQiB9cpN
 RYHA7RCEK2dh6dDccykQk3bC90xXMPg+O3R+C/SkwcnUak1UZaeK/SwQbq/t0tkMzYDRxfJ7
 nyFiKxUehbNF3r9qlJgPqONwX5vJy4/GvDHdddSCxV41P/ejsZ8PykxyJs98UWhF54tGRWFl
 7i1xvaDB9lN5WTLRKSO7wICuLiSz5WZHXMkyF4d+/O5ll7yz/o/JxK5vO/sduYDIlFTvBZDh
 gzaEtNf5tQjsjG4io8E0Yq0ViobLkS2RTNZT8ICq/Jmvl0SpbHRvYwa2DhNsK0YjHFQBB0FX
 IdhdUEzNefcNcYvqigJpdICoP2e4yJSyflHFO4dr0OrdnGLe1Zi/8Xo/2+M1dSSEt196rXaC
 kwu2KgIgmkRBb3cp2vIBBIIowU8W3qC1+w+RdMUrZxKGWJ3juwcgveJlzMpMZNyM1jobSXZ0
 VHGMNJ3MwXlrEFPXaYJgibcg6brM6wGfX/LBvc/haWw4yO24lT5eitm4UBdIy9pKkKmHHh7s
 jfZJkB5fWKVdoCv/omy6UyH6ykLOPFugl+hVL2Prf8xrXuZe1CMS7ID9Lc8FaL1ROIN/W8Vk
 BIsJMaWOhks//7d92Uf3EArDlDShwR2+D+AMon8NULuLBHiEUQARAQABzTJHdWVudGVyIFJv
 ZWNrIChMaW51eCBhY2NvdW50KSA8bGludXhAcm9lY2stdXMubmV0PsLBgQQTAQIAKwIbAwYL
 CQgHAwIGFQgCCQoLBBYCAwECHgECF4ACGQEFAmgrMyQFCSbODQkACgkQyx8mb86fmYGcWRAA
 oRwrk7V8fULqnGGpBIjp7pvR187Yzx+lhMGUHuM5H56TFEqeVwCMLWB2x1YRolYbY4MEFlQg
 VUFcfeW0OknSr1s6wtrtQm0gdkolM8OcCL9ptTHOg1mmXa4YpW8QJiL0AVtbpE9BroeWGl9v
 2TGILPm9mVp+GmMQgkNeCS7Jonq5f5pDUGumAMguWzMFEg+Imt9wr2YA7aGen7KPSqJeQPpj
 onPKhu7O/KJKkuC50ylxizHzmGx+IUSmOZxN950pZUFvVZH9CwhAAl+NYUtcF5ry/uSYG2U7
 DCvpzqOryJRemKN63qt1bjF6cltsXwxjKOw6CvdjJYA3n6xCWLuJ6yk6CAy1Ukh545NhgBAs
 rGGVkl6TUBi0ixL3EF3RWLa9IMDcHN32r7OBhw6vbul8HqyTFZWY2ksTvlTl+qG3zV6AJuzT
 WdXmbcKN+TdhO5XlxVlbZoCm7ViBj1+PvIFQZCnLAhqSd/DJlhaq8fFXx1dCUPgQDcD+wo65
 qulV/NijfU8bzFfEPgYP/3LP+BSAyFs33y/mdP8kbMxSCjnLEhimQMrSSo/To1Gxp5C97fw5
 3m1CaMILGKCmfI1B8iA8zd8ib7t1Rg0qCwcAnvsM36SkrID32GfFbv873bNskJCHAISK3Xkz
 qo7IYZmjk/IJGbsiGzxUhvicwkgKE9r7a1rOwU0ETofVZwEQALlLbQeBDTDbwQYrj0gbx3bq
 7kpKABxN2MqeuqGr02DpS9883d/t7ontxasXoEz2GTioevvRmllJlPQERVxM8gQoNg22twF7
 pB/zsrIjxkE9heE4wYfN1AyzT+AxgYN6f8hVQ7Nrc9XgZZe+8IkuW/Nf64KzNJXnSH4u6nJM
 J2+Dt274YoFcXR1nG76Q259mKwzbCukKbd6piL+VsT/qBrLhZe9Ivbjq5WMdkQKnP7gYKCAi
 pNVJC4enWfivZsYupMd9qn7Uv/oCZDYoBTdMSBUblaLMwlcjnPpOYK5rfHvC4opxl+P/Vzyz
 6WC2TLkPtKvYvXmdsI6rnEI4Uucg0Au/Ulg7aqqKhzGPIbVaL+U0Wk82nz6hz+WP2ggTrY1w
 ZlPlRt8WM9w6WfLf2j+PuGklj37m+KvaOEfLsF1v464dSpy1tQVHhhp8LFTxh/6RWkRIR2uF
 I4v3Xu/k5D0LhaZHpQ4C+xKsQxpTGuYh2tnRaRL14YMW1dlI3HfeB2gj7Yc8XdHh9vkpPyuT
 nY/ZsFbnvBtiw7GchKKri2gDhRb2QNNDyBnQn5mRFw7CyuFclAksOdV/sdpQnYlYcRQWOUGY
 HhQ5eqTRZjm9z+qQe/T0HQpmiPTqQcIaG/edgKVTUjITfA7AJMKLQHgp04Vylb+G6jocnQQX
 JqvvP09whbqrABEBAAHCwWUEGAECAA8CGwwFAmgrMyQFCSbODQkACgkQyx8mb86fmYHlgg/9
 H5JeDmB4jsreE9Bn621wZk7NMzxy9STxiVKSh8Mq4pb+IDu1RU2iLyetCY1TiJlcxnE362kj
 njrfAdqyPteHM+LU59NtEbGwrfcXdQoh4XdMuPA5ADetPLma3YiRa3VsVkLwpnR7ilgwQw6u
 dycEaOxQ7LUXCs0JaGVVP25Z2hMkHBwx6BlW6EZLNgzGI2rswSZ7SKcsBd1IRHVf0miwIFYy
 j/UEfAFNW+tbtKPNn3xZTLs3quQN7GdYLh+J0XxITpBZaFOpwEKV+VS36pSLnNl0T5wm0E/y
 scPJ0OVY7ly5Vm1nnoH4licaU5Y1nSkFR/j2douI5P7Cj687WuNMC6CcFd6j72kRfxklOqXw
 zvy+2NEcXyziiLXp84130yxAKXfluax9sZhhrhKT6VrD45S6N3HxJpXQ/RY/EX35neH2/F7B
 RgSloce2+zWfpELyS1qRkCUTt1tlGV2p+y2BPfXzrHn2vxvbhEn1QpQ6t+85FKN8YEhJEygJ
 F0WaMvQMNrk9UAUziVcUkLU52NS9SXqpVg8vgrO0JKx97IXFPcNh0DWsSj/0Y8HO/RDkGXYn
 FDMj7fZSPKyPQPmEHg+W/KzxSSfdgWIHF2QaQ0b2q1wOSec4Rti52ohmNSY+KNIW/zODhugJ
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <sashiko-outbox-264157@kernel.org>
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
X-Exim-ID: 1xc6cN-00000004Gj4-1ulx
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:42570
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 3
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfEf0L5UvxWpeIUOnnMeoCBDCZgosZQ25dVforwGeoxcqyW+gyPU0HMHSeybqNdfL1NBvmfnsE83EMpu+na5saPFAgrJyRoPu4wtGigvselBynodk65WQ
 sGEkWsxhXUBR+iXnddHc8tglrIMchy3aV0s7qWRpwcswYfafBBwiSM4IqrMSbVxf4Am7pK9nRnIWfsnoJEEiEIgXoxVSpu/Jmvj7yF/aWYhPsL/7kCuMSj8Z

Hi,

On 12/11/26 09:41, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [High] watchdog: gpio: gpio_wdt_ping() re-arms enable-gpios and races
>    on reboot stop
> - [Medium] watchdog: gpio: gpio_wdt_set_enable() ignores GPIO errors and
>    caches state

I am not much concerned about this one (almost all callers of
gpiod_set_value_cansleep() ignore the return value), but the other problems
look real to me. Please either fix or explain why the problems don't apply.

Thanks,
Guenter


> - [Medium] watchdog: gpio: gpio_wdt_probe() disarms adopted watchdog via
>    GPIOD_OUT_LOW
> - [Medium] watchdog: gpio: gpio_wdt_probe() arms enable-gpios before
>    deferred registration
> --
> 
> commit 37d35084f6da675a20b8a7fc58838b12ba6dfbdf
> Author: Anatoliy Oleinikov <admin@wizle.tech>
> 
> watchdog: gpio: Support enable GPIOs
> 
> This patch adds optional enable-gpios support to the GPIO watchdog driver,
> asserting the enable lines on the first ping and deasserting them when
> disabling the watchdog or when registration fails.
> 
>> diff --git a/drivers/watchdog/gpio_wdt.c b/drivers/watchdog/gpio_wdt.c
>> index 4f4f9e9a70312..cde4c3b754ad7 100644
>> --- a/drivers/watchdog/gpio_wdt.c
>> +++ b/drivers/watchdog/gpio_wdt.c
> 
> [ ... ]
> 
>> @@ -37,8 +39,20 @@ struct gpio_wdt_priv {
>>   	struct watchdog_device	wdd;
>>   };
>>   
>> +static void gpio_wdt_set_enable(struct gpio_wdt_priv *priv, bool enable)
>> +{
>> +	if (!priv->enable || priv->enabled == enable)
>> +		return;
>> +
>> +	for (unsigned int i = 0; i < priv->enable->ndescs; i++)
>> +		gpiod_set_value_cansleep(priv->enable->desc[i], enable);
>> +	priv->enabled = enable;
>> +}
> 
> [Severity: Medium]
> Can gpiod_set_value_cansleep() fail here and leave priv->enabled out of sync
> with the hardware?
> 
> Sleeping GPIO controllers such as I2C or SPI expanders can return a negative
> error from gpiod_set_value_cansleep().  If asserting an enable GPIO fails on
> the first ping, caching priv->enabled = true skips future retries and leaves
> the watchdog permanently disarmed.
> 
> If deasserting fails during gpio_wdt_disable(), returning 0 from
> gpio_wdt_stop() also prevents watchdog_stop() from restoring WDOG_HW_RUNNING
> and keeping a still-armed watchdog fed.
> 
>>   static void gpio_wdt_disable(struct gpio_wdt_priv *priv)
>>   {
>> +	gpio_wdt_set_enable(priv, false);
>> +
>>   	/* Eternal ping */
>>   	gpiod_set_value_cansleep(priv->gpiod, 1);
>>   
>> @@ -64,6 +78,10 @@ static int gpio_wdt_ping(struct watchdog_device *wdd)
>>   		gpiod_set_value_cansleep(priv->gpiod, 0);
>>   		break;
>>   	}
>> +
>> +	/* Enable the watchdog only once it is fed */
>> +	gpio_wdt_set_enable(priv, true);
>> +
>>   	return 0;
>>   }
> 
> [Severity: High]
> Can gpio_wdt_ping() re-arm enable-gpios after watchdog_reboot_notifier()
> stops the watchdog?
> 
> watchdog_reboot_notifier() calls wdd->ops->stop() directly without holding
> wd_data->lock, clearing WDOG_HW_RUNNING, or cancelling wd_data->timer.
> When !priv->always_running, gpio_wdt_disable() deasserts enable-gpios,
> clears priv->enabled, and switches a toggle priv->gpiod to input.
> 
> Because wd_data->timer keeps firing during device_shutdown() or halt,
> watchdog_ping_work() can still call gpio_wdt_ping().  In HW_ALGO_TOGGLE
> mode, gpiod_set_value_cansleep(priv->gpiod, ...) fails with -EPERM on the
> input pin (ignored), and gpio_wdt_set_enable(priv, true) unconditionally
> re-asserts enable-gpios, risking an unexpected reset during shutdown.
> 
> There is also a data race on priv->enabled and priv->enable->desc[] because
> watchdog_reboot_notifier() does not hold wd_data->lock while gpio_wdt_start()
> sets WDOG_HW_RUNNING before gpio_wdt_ping() asserts enable-gpios:
> 
> CPU0                              CPU1
> gpio_wdt_start()
>    set_bit(WDOG_HW_RUNNING, ...)
>    gpio_wdt_ping()
>      gpio_wdt_set_enable(..., true)
>        gpiod_set_value_cansleep()
>                                    watchdog_reboot_notifier()
>                                      gpio_wdt_stop()
>                                        gpio_wdt_disable()
>                                          gpio_wdt_set_enable(..., false)
>                                            priv->enabled == false  <-- skips
>        priv->enabled = true  <-- stays armed across reboot
> 
> Without a driver-internal lock around enable state and a flag preventing
> re-enable after stop, reboot can leave the watchdog armed or multiple
> enable GPIOs in split states.
> 
> [ ... ]
> 
>> @@ -157,6 +175,11 @@ static int gpio_wdt_probe(struct platform_device *pdev)
>>   	if (IS_ERR(priv->gpiod))
>>   		return PTR_ERR(priv->gpiod);
>>   
>> +	priv->enable = devm_gpiod_get_array_optional(dev, "enable", GPIOD_OUT_LOW);
>> +	if (IS_ERR(priv->enable))
>> +		return dev_err_probe(dev, PTR_ERR(priv->enable),
>> +				     "failed to get enable-gpios\n");
> 
> [Severity: Medium]
> Does requesting enable-gpios with GPIOD_OUT_LOW disarm an already-running
> bootloader watchdog in adopt mode?
> 
> When adopt is true, gpio_wdt_adopt() sets WDOG_HW_RUNNING without pinging
> or asserting enable-gpios, relying on the watchdog core to ping later.  If
> handle_boot_enabled is false, watchdog_cdev_register() never starts
> wd_data->timer, so enable-gpios stay deasserted permanently and boot-failure
> recovery is lost.
> 
> Even with handle_boot_enabled enabled, __watchdog_ping() defers the first
> ping by min_hw_heartbeat_ms, leaving an adopted watchdog disarmed for that
> window (or permanently if open_timeout expires first).  A later probe error
> or -EPROBE_DEFER on reset-from-wdt also leaves the bootloader watchdog
> disarmed.
> 
> [ ... ]
> 
>> @@ -210,7 +233,11 @@ static int gpio_wdt_probe(struct platform_device *pdev)
>>   		gpio_wdt_start(&priv->wdd);
>>   	}
>>   
>> -	return devm_watchdog_register_device(dev, &priv->wdd);
>> +	ret = devm_watchdog_register_device(dev, &priv->wdd);
>> +	if (ret)
>> +		gpio_wdt_set_enable(priv, false);
>> +
>> +	return ret;
>>   }
> 
> [Severity: Medium]
> Can this leave enable-gpios asserted without a ping worker when
> CONFIG_GPIO_WATCHDOG_ARCH_INITCALL is enabled?
> 
> With CONFIG_GPIO_WATCHDOG_ARCH_INITCALL=y, gpio_wdt_probe() runs at
> arch_initcall before watchdog_init() at subsys_initcall_sync.  Here
> gpio_wdt_start() asserts enable-gpios before devm_watchdog_register_device(),
> which only queues wdd for deferred registration and returns 0.
> 
> If initcalls before subsys_initcall_sync exceed hw_margin_ms, the board can
> reset before pings begin.  If watchdog_deferred_registration() later fails,
> its error is discarded, so the rollback here never runs and enable-gpios
> remains asserted with nothing feeding the watchdog.
> 

