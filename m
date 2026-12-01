Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796112226;
	b=qGHaAujVxbZqsMNUNRIvizCWAoyb+8skepl8mQ8hcdCfdup8zhLY9OWszMDr4YqSRwlK
	 OehXuejimFVvAMAGPYXptqlvOZyucWEodtplevbSPqWNSCQUxS/IrlpqzHmLH1WtlTXrX
	 c0eBGY/X2n5d7Wf5xrPywzi4LV9GhNt/SOmuaw2snDMpjP8YaCBMFv3henBcj5zDZ2TMs
	 DQLfFq4gcpixZD0nugZsyOtD9jfQl7XpinT5EtJsIlfxJeuufQ6CsxQIBu8kkiESHGLX4
	 +jFTZpb1qZH6C0OaVtLS1WUGd3OSqohhK7NCoIJ/zcPeucS79kV7weCYjUdaxWSP77g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796112226;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=OTPgVGbyo65+k6QhiJRqwcHoQS2PVit2yLd9+GxEbEY=;
	b=zYfD2Y3sVZHU14gcRhRT5GoAxy4b+aeW7nz6tGG9T2hZc00bHymD2NghOFpj5O+qAAK0
	 dfQp2Dabih/FCBCU9RA0vrkkrletISMAUX95NW9N4qHe5j4W7dqJ9vXYXmGlwzR2XrE9S
	 18LKf+yoBG4Nue2e7PHjgYBBto1k4xiTLjuiHcn6JgHJJgFybbbwQ17LvcJZiNpQ1V+l9
	 307x+RNE/suPfe7tcY/TXs2v+QSlzsqmDlfsAUwo+VnKe5NvgWOqcxKmSz6kDpwVtR4rg
	 f6uEa3s3VCfmj/9sScyDGa58gL0st/8PQ2ou+w7wIktFl0g44+cyn6VvKlxM3kaMy1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uw3CcCy+;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1A03606A325
	for <linux-watchdog@vger.kernel.org>; Tue,  1 Dec 2026 08:03:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1A03606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uw3CcCy+
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c5127c7abd5so1752674266b.3
        for <linux-watchdog@vger.kernel.org>; Tue, 01 Dec 2026 00:03:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796112224; x=1796717024; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OTPgVGbyo65+k6QhiJRqwcHoQS2PVit2yLd9+GxEbEY=;
        b=Uw3CcCy+uPUoGD1o3AunRO7AEiL2a+lc/NwvN3yzTQpZdHMHtNxquL44C+L/wss/SI
         A8YpXOPQt9hjFxTVCGxWLDLBnmz6b4PUpyAMKo5CW33oYZWPEI0ZHuRTJA9/tGNK6dPt
         s8A/7vCP7H2s6sAsNaJU/+Nx0iw7wOYCiOTh/S8e/B7D4AidNHTydlDAThFAmvItbkxW
         DmMUCqzl5w8ctwvUAXyzrdNYWoJhLRlz4lEQoEyz0SoG0SrtVfAZRaF03Q851dixEV61
         59twq0ELQ2wTG8qKLv1DWzWtYquDman1psiNzNIRiQSktTtn7XPWqE35pSUkt/g9pfqr
         llWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796112224; x=1796717024;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OTPgVGbyo65+k6QhiJRqwcHoQS2PVit2yLd9+GxEbEY=;
        b=G+fvNGMe9/eJcF+E9L1rfuwFN/0h77P5SpBGlte1CIcBFmMO9tqRtGdJN8T6vkB8aW
         Ra1p0XsaTvdKd+RqqcGhTYUo+1y4B1Iv4JBKhIu0RCkmPS+x58rK4r6Zgmaf18C8CEE+
         ubysVc6y6MriDnibh72ji96ZkFyr8h5Me+T3mA4EiBrpZrt4MceWz74z7/ZevxjIU5VZ
         Pd1X4joti08I+vfOt7w9nsfWaGz3+xHZjS2xhMvkJazeQWzlR6/78ceidbfwT3CExISb
         pnEfYKeIXM+CnQwFolJX1itK8t9cjfU985+S2QXV85MTluXryORFCu0vol55tNIb2d0X
         U4/w==
X-Forwarded-Encrypted: i=1; AL+hErGrHKblR0fmZ7F+XoAuEgls0ja3Y4Ze8eoidF9monSsDAVIAXpX32Xu7DmXS3xDkDeWK6OVXmHTG8TVtezCTg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+yrGCzIczUKPYtwovd4WvrjGRApjNbV00ns/54kdCatxClHtDt
	lbEexxJyc83CSPIi+VWtPkZZgsrMAVj0unLAMiZMkF6f7AnQxgsYlrmG
X-Gm-Gg: AZFdTZcpTIVBetJH9bMi3coyKtFA9JHkekBjAVHbDdZVj57lCymEoW47A26E2CQT1go
	Ljh4IJBcW/JBOQPwvJUur6XXNzwDyDHy1Tv78JRN57WjN95OC35W6pD96biuGBGrbcpKkBTsZL2
	IRcyxrdoQrmgwgco2m89LLFyeGMZsV8iR5/U3rGlYl7daqEvuLE3c718+UURqe2fOjJ1MMyR/G1
	LUIJ6d6SSQZiF0sFMLogoj5kp7ZHXZyPhW8dIZmLHToK1JLFBnh2WpKvkyTxrJMwHfs33/zurf/
	DDba4JKMDdG8eBdikqtU0a9M7JkqFcRZGhMmB2QU6aPTGE/MHIW2Lpsb4zXYaLmnHp8ohbvmG1f
	rKrFHtOWMwNXkP5hOSEKtjMcqbM5cTHbfW+Z/8CwTjHY2kuJDuk9yP3uEcIcbG328dfN4/Awm/s
	imTI9L61CAVDQzMrXOysR87f6Rsa0xvh6gy+2MXD3AV2jFQ3tjx9FeA3cZCq0gBsgAQIpDbvK3+
	ep/5yv+vXt36+tkigkcLsIUWxhrY2tV082+r6aaC3snikzkomJZFVJfQ15qdU8E1K4rD7UG1RzL
	q9zh+SIbu+DQyHGmWf64y3BYBG0lAmfIRUh1
X-Received: by 2002:a17:907:9283:b0:c51:b3bf:14da with SMTP id a640c23a62f3a-c51b3bf1f93mr1531402266b.39.1796112224076;
        Tue, 01 Dec 2026 00:03:44 -0800 (PST)
Received: from [10.38.18.54] ([213.255.186.37])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae688f8sm1264613166b.25.2026.12.01.00.03.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 00:03:43 -0800 (PST)
Message-ID: <91a23265-b2ae-4ed0-9593-d31d19a62b72@gmail.com>
Date: Tue, 1 Dec 2026 10:03:42 +0200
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
To: Ian Rogers <irogers@google.com>, Wim Van Sebroeck
 <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>
Cc: Nathan Chancellor <nathan@kernel.org>, linux-watchdog@vger.kernel.org,
 llvm@lists.linux.dev, linux-kernel@vger.kernel.org,
 Lee Jones <lee@kernel.org>
References: <20261130225410.98349-1-irogers@google.com>
 <20261130225410.98349-3-irogers@google.com>
Content-Language: en-US, en-AU, en-GB, en-BW
From: Matti Vaittinen <mazziesaccount@gmail.com>
In-Reply-To: <20261130225410.98349-3-irogers@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 01/12/2026 00:54, Ian Rogers wrote:
> watchdog_open() calls try_module_get(wdd->ops->owner) to prevent the
> watchdog driver module from being unloaded while /dev/watchdog is open,
> and watchdog_release() calls module_put(wdd->ops->owner). Because
> try_module_get(NULL) succeeds without incrementing any module reference
> count, omitting .owner = THIS_MODULE allows the module to be unloaded
> while the watchdog character device is open.
> 
> Set .owner = THIS_MODULE in bd96801_wdt_ops, found with Clang's
> require_explicit_initialization attribute.
> 
> Fixes: 09dad69757b6 ("watchdog: ROHM BD96801 PMIC WDG driver")
> Signed-off-by: Ian Rogers <irogers@google.com>

Reviewed-by: Matti Vaittinen <mazziesaccount@gmail.com>

Thanks a lot!

This made me wonder, would it be possible to do some macro-magic so the 
.owner was automatically set upon driver registration to wdg-core, when 
driver is built as a module?

Yours,
	-- Matti

-- 
Matti Vaittinen
Linux kernel developer at ROHM Semiconductor
Oulu Finland

~~ When things go utterly wrong vim users can always type :help! ~~
