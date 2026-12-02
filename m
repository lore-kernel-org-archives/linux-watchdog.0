Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796196484;
	b=W72zOuy7Ka1gIDaizqhZmTA1+7oB/79AC08BKwKnICo0goi26QzAOhPFvLeQN9HRQjs+
	 b0fls2kOzR/hGZorH2/K8mWh02zu1qWeAYU5H1YZdGxMMXvpTwOi+Q6VtfRxxRVsNmUm7
	 gdqIDOF2aMyfsenItG27o5bFmo9qnqWWhUUfkSmny06QaXHlc9DVcy2RJ/IDZtxub8syn
	 XbvfV7npn9iykNGWtOEvuoZQLU87cCANVLguRMDWJKfIHJ3j9IkC6LZkszLEq5JyMfaub
	 Kntzt1/HQefgTikBbd5LuN4NEIijmLtggOlTpMGxQeOFffwdK6FTVdJzIRegm69lYLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796196484;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=4WKt8ZEjys0WXBip682LSl8q2SC5sMH1pYWwdtTXVvI=;
	b=dhvE2kBGN4vmWd1lELwP7tLKYsXOOteFGEUys4uVJfpWSUlJNZnljaNWzvaoIqGA/vzd
	 p7W9Tw43rQ0rSLRAxvzGM1gCNP2uc79vITHjSrikSFJNtUINHCQyuNXiEnibDkKCH754d
	 e3kMKzGULYZM9vbJ1ylOo3eLd34OTUZUkFUO0oaUtoHaXC3gyY9ZmEx0F1e3lm6sJmEmQ
	 jXIXnPsTAlgqt736IchpKGxkwhpxEUbGml6SXSqWUvV0VZPqmUz7A0aQ+km8gFADgoZ5f
	 2LJcSWTjM6UTrBIIfMZXZIUosMfc/IQ2eX84b/IcJTSzhTs1aJQ7giaN2aOLpHKTeKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b="TE5Q/VBE";
	arc=none smtp.remote-ip=44.202.169.37
Received: from omta038.useast.a.cloudfilter.net (omta038.useast.a.cloudfilter.net [44.202.169.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1CE7606A31A
	for <linux-watchdog@vger.kernel.org>; Wed,  2 Dec 2026 07:28:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1CE7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=TE5Q/VBE
Received: from eig-obgw-6001b.ext.cloudfilter.net ([10.0.30.143])
	by cmsmtp with ESMTPS
	id YRxpxXODwV16IYel0x3GuI; Wed, 02 Dec 2026 07:28:02 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id YekzxOAHrdRrRYel0xMrQw; Wed, 02 Dec 2026 07:28:02 +0000
X-Authority-Analysis: v=2.4 cv=LOhmQIW9 c=1 sm=1 tr=0 ts=6b0fc882
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=_jlGtV7tAAAA:8
 a=1XWaLZrsAAAA:8 a=pGLkceISAAAA:8 a=VabQPgT4SU5rDFlUTd0A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=nlm17XC03S6CtCLSeiRr:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=4WKt8ZEjys0WXBip682LSl8q2SC5sMH1pYWwdtTXVvI=; b=TE5Q/VBEw5wg
	cMZ0VMpZTg32wfTKjlbnELwa6nqPgq+h8uGeIp7ycON3Gs7mF1Jky7qzDw0KiGjisemF560MmblOF
	KPRfhhv2/LNdWtjXrhWEFXUjST2dYgyCKij4jQjKeI1z9IyFxibJwOVxhEgSl3ecyHw5nBa7/BEhW
	fVWj4ZM9HuTaLP8v3QDViGZTqaO8sGzrCtYXJ9UsN36Dic5/ytfUhpyZti50C40aik8Yw0dugpaP4
	T3mRjqi7hRVPKG1vx0QwE0XcFgq9h2P37TWn1BoeY+fvYW8js9t3Eu56J61u1BCO5KN1bQL32A7Bt
	ZuWXyBne03bhMD7PsQlMrQ==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:50988)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <linux@roeck-us.net>)
	id 1xYekz-000000028z4-2hTa;
	Wed, 02 Dec 2026 12:58:01 +0530
Message-ID: <30e0059d-2e8f-4766-90c5-e7c810f92a75@roeck-us.net>
Date: Tue, 1 Dec 2026 23:28:00 -0800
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
Subject: Re: [PATCH 2/5] watchdog: bd96801_wdt: Set .owner = THIS_MODULE in
 watchdog_ops
To: Matti Vaittinen <mazziesaccount@gmail.com>,
 Ian Rogers <irogers@google.com>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>,
 Nathan Chancellor <nathan@kernel.org>, linux-watchdog@vger.kernel.org,
 llvm@lists.linux.dev, linux-kernel@vger.kernel.org,
 Lee Jones <lee@kernel.org>
References: <20261130225410.98349-1-irogers@google.com>
 <20261130225410.98349-3-irogers@google.com>
 <91a23265-b2ae-4ed0-9593-d31d19a62b72@gmail.com>
 <122533eb-1d79-44d9-85c2-5b7977f02f08@roeck-us.net>
 <CAP-5=fW841OMppUnPFhQHruMJdgJvKQtbCN9SPCp_kDrwu3z5g@mail.gmail.com>
 <58ddcba6-d1be-4c4c-987d-eb7170dc716b@gmail.com>
 <c58ee0fb-72e6-4307-bd8d-3921f458c661@roeck-us.net>
 <af57a823-ea32-4e4e-ac44-c4b85fe6bad1@gmail.com>
Content-Language: en-US
From: Guenter Roeck <linux@roeck-us.net>
Autocrypt: addr=linux@roeck-us.net; keydata=
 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
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <af57a823-ea32-4e4e-ac44-c4b85fe6bad1@gmail.com>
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
X-Exim-ID: 1xYekz-000000028z4-2hTa
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:50988
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 4
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfIMzBVjBkWiWPWyxBCWWPXrj/jX2XvzUmj4hpO1mzEr7GuUsN35MgFrKOQO6xXSdv84hDskafvyDUhVFXU17x3QHHSizcdcdc6g4XJl5R2GwSR+r8IAG
 o52uoGvYT5/DMl33T1F+llMYOFfGev2jmYt1XEf6pSW1N3HwsF7LPp2uneGdhjcViqdSAAYinmWcIouQWXzGzQ6o3HRqLWers96xJeBZ2ffF+9GNv/30FOqT

On 12/1/26 22:38, Matti Vaittinen wrote:
> On 01/12/2026 21:24, Guenter Roeck wrote:
>> On 12/1/26 09:43, Matti Vaittinen wrote:
>>> On 01/12/2026 19:19, Ian Rogers wrote:
>>>> On Tue, Dec 1, 2026 at 8:19 AM Guenter Roeck <linux@roeck-us.net> wrote:
>>>>>
>>>>> On 12/1/26 00:03, Matti Vaittinen wrote:
>>>>>> On 01/12/2026 00:54, Ian Rogers wrote:
>>>>>>> watchdog_open() calls try_module_get(wdd->ops->owner) to prevent the
>>>>>>> watchdog driver module from being unloaded while /dev/watchdog is open,
>>>>>>> and watchdog_release() calls module_put(wdd->ops->owner). Because
>>>>>>> try_module_get(NULL) succeeds without incrementing any module reference
>>>>>>> count, omitting .owner = THIS_MODULE allows the module to be unloaded
>>>>>>> while the watchdog character device is open.
>>>>>>>
>>>>>>> Set .owner = THIS_MODULE in bd96801_wdt_ops, found with Clang's
>>>>>>> require_explicit_initialization attribute.
>>>>>>>
>>>>>>> Fixes: 09dad69757b6 ("watchdog: ROHM BD96801 PMIC WDG driver")
>>>>>>> Signed-off-by: Ian Rogers <irogers@google.com>
>>>>>>
>>>>>> Reviewed-by: Matti Vaittinen <mazziesaccount@gmail.com>
>>>>>>
>>>>>> Thanks a lot!
>>>>>>
>>>>>> This made me wonder, would it be possible to do some macro-magic so the .owner was automatically set upon driver registration to wdg- core, when driver is built as a module?
>>>>>>
>>>>>
>>>>> Possibly, either by defining a macro such as DEFINE_WATCHDOG_OPS,
>>>>> or by moving ownership out of watchdog_ops (no idea though if/how
>>>>> that might work, and it sounds complicated).
>>>
>>> I was thinking something like renaming
>>> devm_watchdog_register_device() to
>>> __devm_watchdog_register_device()
>>>
>>> and adding a macro
>>> #define devm_watchdog_register_device(...)
>>>
>>> which fills the .owner with THIS_MODULE and calls the __devm_watchdog_register_device().
>>>
>>
>> That would only work if watchdog_ops is not constant, and I really
>> would not want to change that.
> 
> Right. I missed this. It makes sense to keep ops const. Thanks for the explanation. Let's drop this idea then.
> 
>>
>> $ git grep "const struct watchdog_ops" | wc
>>      152    1059   12427
>>
>>> Not sure how big of a hassle that would be though.
>>>
>>>>>
>>>>> It might be simpler to just add a check into the watchdog core
>>>>> and ensure that the owner is set when a watchdog is registered.
>>>
>>> I was considering this but if I understand it right, omitting setting the .owner is legitimate when driver is built-in. I couldn't figure out how the core could check if driver doing the registration was built as a module.
>>>
>>
>> Oh, I don't know. I would think this should be an acceptable burden
>> for the (I think) two watchdog drivers which must be built into
>> the kernel.
> 
> You know it far better than me how requiring the .owner to be always populated impacts the drivers overall. I didn't know how common it is to only support building in the watchdog.
> 
> I think there's still another problem. Looking at the init.h, we have:
> 
> #ifdef MODULE
> extern struct module __this_module;
> #define THIS_MODULE (&__this_module)
> #else
> #define THIS_MODULE ((struct module *)0)
> #endif
> 
> How to distinguish a case where the driver is configured to be built in "((struct module *)0)", from the case where the .owner is not set? Wouldn't the core check cause false alarms for all drivers when built in?
> 

It ends up being a bit complicated. One way to do it would be to
actually introduce a shim macro as you had suggested, only use it to
validate .owner instead of setting it.

extern int _watchdog_register_device(struct watchdog_device *, struct module *);

#define watchdog_register_device(struct watchdog_device *wdd) \
	_watchdog_register_device(wdd, THIS_MODULE)

and replace the existing watchdog_register_device() with

int _watchdog_register_device(struct watchdog_device *wdd, struct module *owner)
{
	...

	if (wdd->owner != owner)
		return -EINVAL;
	...
}

I am not sure if that would be worth the trouble, though.

> Anyways, adding the __must_init as suggested by Ian should help though. I've understood using Clang is quite popular (even though I still use gcc for a lot of my work).
> 

Same here, but 0-day uses clang, so a failure to set .owner would
still be reported. Also, I am sure that Sashiko will pick this up pretty
quickly.

Thanks,
Guenter

