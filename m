Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796881436;
	b=Bm0iEyw1Zh2zup7Lzy06ia1JPgd/6/eu3tzNQhItxJolgCQK8MKCiH6Y0IR3rcKcYw7A
	 M1eCKDqsz0/TCYgLa5knfgui+nSVIdI+2ovOx3X9EPIfNryJEv5hprSlzJSMWw/tit9nH
	 3G3ZTI/nqjcKft2/L7a8qZ2pY96Ldc8RNB6FdOdmiXHaCJ51eCIYVLv9iSBFHcb+gpu6U
	 hiRmLfbTSUqed8awL445pXvzZTUynUQMJ8R5yGJPbTsTO4Q2GQ9wPeewqueXiSUUBwgQ8
	 PMw/8/Pyvo3YVEKwUp/NHcqq/FDSVu6jOadXWV4SBRBm12zO4BzLtYlcrtbeeeDqscQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796881436;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=wOSlbAfIZxUTFoAeq53uAuFqh5L6/4SotO5JE1vD3Oo=;
	b=xDU3KrHAwMpTlYD/r9sX3l4ojDOURkBs6asKasC8PIif3io9tUEzoDtKCZ7Tuy0x91yb
	 BKmU8M1HP3qouRVQq5ricrvhCsZRs71SEYAis+Ec78hD11mcZqTk1i8VbUFLh3pt6mVJX
	 QZtJTPtkeT9BbsE8iS0FLuSaArqWqLxqv8EkdKOO9beU9JuuhcnYBZ1VkCjX0aC/GYPx3
	 8DtxClglIxXpyS9nP6/TrA0Rb5wQ5pOxsFn/rcuhiUb/3vSY/6i7NyvcqD3U6deu3wh58
	 K2XnnNTFGgdSQAVUjp0ze1V0MjeHS1waPdMPmbJ5Yxjnw3JPGUrqVp5J9HpYZawmUug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b="h7F/HG+i";
	arc=none smtp.remote-ip=35.89.44.39
Received: from omta40.uswest2.a.cloudfilter.net (omta40.uswest2.a.cloudfilter.net [35.89.44.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3A58606A31A
	for <linux-watchdog@vger.kernel.org>; Thu, 10 Dec 2026 05:43:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3A58606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=h7F/HG+i
Received: from eig-obgw-6007b.ext.cloudfilter.net ([10.0.30.166])
	by cmsmtp with ESMTPS
	id bSO1xdA8hyb4YbWwdxAljr; Thu, 10 Dec 2026 05:43:55 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id bWwcxsVyTxnYNbWwcx8kE9; Thu, 10 Dec 2026 05:43:54 +0000
X-Authority-Analysis: v=2.4 cv=UuVjN/wB c=1 sm=1 tr=0 ts=6b1a3c1a
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=_jlGtV7tAAAA:8
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=HzUCiqf4J5_GtvMh8O4A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=O8hF6Hzn-FEA:10 a=nlm17XC03S6CtCLSeiRr:22
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=wOSlbAfIZxUTFoAeq53uAuFqh5L6/4SotO5JE1vD3Oo=; b=h7F/HG+iXkuj
	60NplAonXtoczhCekEA6s4u+DYL0vBlnY3EuX0oBvp1P56YYbgN4DAgSiXkMVkf4dclPDD9Glw/3l
	m3ixuC2d+WVR9RjQtKh4M97rg86Az36icGG49ka8ZVFISZkgzao65dS/HfwOkq98sLT/MIxEDg5+g
	c8ho2fJaBOQ/amyQ7tGjWnhWbohrPjYPbhR+owQnEzsd2y8eIudVouH8JvYjN94+Kp4EjE+AexabJ
	9PS4QYNz0WSTCpIp2+38Ucz8OVER2NUUSjEHeo1l4peHabspEGqc331AsD0+O5BrV8DhiHsqrWxFg
	VEEw5MdXuEt67gs22HjuHA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:44168)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xbWwc-00000002FQ2-1SB3;
	Thu, 10 Dec 2026 11:13:54 +0530
Message-ID: <98d00949-8090-46f7-bf0b-a2adeb1318bb@roeck-us.net>
Date: Wed, 9 Dec 2026 21:43:53 -0800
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
Subject: Re: [PATCH v3 2/2] watchdog: ath79_wdt: convert to the watchdog core
To: Rosen Penev <rosenp@gmail.com>
Cc: sashiko-reviews@lists.linux.dev, linux-watchdog@vger.kernel.org
References: <20261210032653.175241-1-rosenp@gmail.com>
 <20261210032653.175241-3-rosenp@gmail.com> <sashiko-outbox-260113@kernel.org>
 <51e89cd8-7aa8-4e6a-8470-c92786447a73@roeck-us.net>
 <CAKxU2N8wMGQxKo+KBU1MBpHhga9+t9wr5u6ab1y_5CO4tfRKUw@mail.gmail.com>
Content-Language: en-US
From: Guenter Roeck <linux@roeck-us.net>
Autocrypt: addr=linux@roeck-us.net; keydata=
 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
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <CAKxU2N8wMGQxKo+KBU1MBpHhga9+t9wr5u6ab1y_5CO4tfRKUw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xbWwc-00000002FQ2-1SB3
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:44168
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 1
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfLWh/Hnq5S4/RA3BAW0mmcyygo1U4XcM+OU4PQJUNBhqdCWQy/pKs8dXbsqO/1OnsGtEIFAV9XY4hl4YwGMdylUzpHrXAN3QG2v3qMewoPKCkZfqZrwv
 O/Som0B9P5S/GdTZioZ0pDcAzKwpAu8SjpB580NvSZlAzgp7NVFJSjk0haMAH2wn6gnHJZ+SLlnhdft3KG6TOSw7nVeXESgoxXCxCHrhpYDi4E6bphz5PBb8

On 12/9/26 20:29, Rosen Penev wrote:
> On Wed, Dec 9, 2026 at 8:26 PM Guenter Roeck <linux@roeck-us.net> wrote:
>>
>> On 12/9/26 19:52, sashiko-bot@kernel.org wrote:
>>> Thank you for your contribution! Sashiko AI review found 2 potential
>>> issues to consider:
>>> - [Medium] watchdog: ath79_wdt_probe() unconditionally pings
>>>     boot-enabled watchdog
>>> - [Low] watchdog: redundant ath79_wdt_set_timeout() skips pretimeout
>>>     invalidation
>>> --
>>>
>>> commit c8ead65afb6cff991d31de86d5d70924e415be0b
>>> Author: Rosen Penev <rosenp@gmail.com>
>>>
>>> watchdog: ath79_wdt: convert to the watchdog core
>>>
>>> This commit converts the ath79_wdt driver from a standalone miscdevice with
>>> global state to the watchdog core framework with per-device state.
>>>
>>>> diff --git a/drivers/watchdog/ath79_wdt.c b/drivers/watchdog/ath79_wdt.c
>>>> index 3c04fcd96beb8..4c73d32bf3b3e 100644
>>>> --- a/drivers/watchdog/ath79_wdt.c
>>>> +++ b/drivers/watchdog/ath79_wdt.c
>>>
>>> [ ... ]
>>>
>>>> +static int ath79_wdt_set_timeout(struct watchdog_device *wdd,
>>>> +                             unsigned int new_timeout)
>>>>    {
>>>> -    if (len) {
>>>> -            if (!nowayout) {
>>>> -                    size_t i;
>>>> -
>>>> -                    clear_bit(WDT_FLAGS_EXPECT_CLOSE, &wdt_flags);
>>>> -
>>>> -                    for (i = 0; i != len; i++) {
>>>> -                            char c;
>>>> -
>>>> -                            if (get_user(c, data + i))
>>>> -                                    return -EFAULT;
>>>> +    wdd->timeout = new_timeout;
>>>>
>>>> -                            if (c == 'V')
>>>> -                                    set_bit(WDT_FLAGS_EXPECT_CLOSE,
>>>> -                                            &wdt_flags);
>>>> -                    }
>>>> -            }
>>>> -
>>>> -            ath79_wdt_keepalive();
>>>> -    }
>>>> -
>>>> -    return len;
>>>> +    return ath79_wdt_ping(wdd);
>>>>    }
>>>
>>> [ ... ]
>>>
>>>> +static const struct watchdog_ops ath79_wdt_ops = {
>>>>       .owner          = THIS_MODULE,
>>>> -    .write          = ath79_wdt_write,
>>>> -    .unlocked_ioctl = ath79_wdt_ioctl,
>>>> -    .compat_ioctl   = compat_ptr_ioctl,
>>>> -    .open           = ath79_wdt_open,
>>>> -    .release        = ath79_wdt_release,
>>>> -};
>>>> -
>>>> -static struct miscdevice ath79_wdt_miscdev = {
>>>> -    .minor = WATCHDOG_MINOR,
>>>> -    .name = "watchdog",
>>>> -    .fops = &ath79_wdt_fops,
>>>> +    .start          = ath79_wdt_start,
>>>> +    .stop           = ath79_wdt_stop,
>>>> +    .ping           = ath79_wdt_ping,
>>>> +    .set_timeout    = ath79_wdt_set_timeout,
>>>>    };
>>>
>>> [Severity: Low]
>>> Does ath79_wdt_ops need a .set_timeout callback?
>>>
>>> When wdd->ops->set_timeout is set, watchdog_set_timeout() skips clearing
>>> wdd->pretimeout when wdd->pretimeout >= wdd->timeout.  Under
>>> CONFIG_WATCHDOG_HRTIMER_PRETIMEOUT, lowering the timeout leaves a stale
>>> pretimeout in UAPI reads and silently re-arms it if timeout is raised.
>>>
>>> WDIOC_SETTIMEOUT also calls watchdog_ping() immediately afterward, so
>>> this duplicates the WDOG_REG_TIMER write.  Omitting .set_timeout while
>>> keeping WDIOF_SETTIMEOUT lets the core update wdd->timeout, clear
>>> out-of-range pretimeouts, and ping once.
>>>
>>
>> Correct.
> Removed.
>>
>>> [ ... ]
>>>
>>>> +    if ((ctrl & WDOG_CTRL_ACTION_MASK) == WDOG_CTRL_ACTION_FCR) {
>>>> +            /* reload the timer with our timeout and let the core ping it */
>>>> +            ath79_wdt_ping(&wdt->wdd);
>>>> +            set_bit(WDOG_HW_RUNNING, &wdt->wdd.status);
>>>>       }
>>>
>>> [Severity: Medium]
>>> Should ath79_wdt_probe() skip calling ath79_wdt_ping() here?
>>>
>>> With CONFIG_WATCHDOG_HANDLE_BOOT_ENABLED=n or
>>> watchdog.handle_boot_enabled=0, this overwrites the bootloader's
>>> WDOG_REG_TIMER countdown with the 15 s default.  If the bootloader armed
>>> a longer countdown for userspace startup, this can trigger an early reset.
>>>
>>> WDOG_REG_TIMER is also modified even if devm_watchdog_register_device()
>>> later fails.  watchdog_cdev_register() already schedules an immediate
>>> ping when handle_boot_enabled is set and leaves the timer alone
>>> otherwise, so setting WDOG_HW_RUNNING without pinging should be enough.
>>>
>>
>> Also correct (unless there is a special reason to keep that, which should
>> be documented).
> Removed.
> 
> Will resend in 24 hours (I think that's the policy).


I don't mind if you resend right away. I'd declare the policy for watchdog
and hwmon to be "24 hours or until after the maintainer replied, whatever
comes first". Actually, I don't even mind if people send new versions
immediately after they get Sashiko's feedback - that saves me time,
because I don't even have to look at that feedback.

Thanks,
Guenter

