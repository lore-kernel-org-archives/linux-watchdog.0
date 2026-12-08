Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796702080;
	b=gAw1jcmAFvcuzHN2dOknEFP6oB+hRuBPPzCxZspYyLhWYq56nSaSt3loG5NrlPcrGZF7
	 37y9ffCSJgB+quf1Eeh6wzIM3VLiF88ASgBNcNFUT7b4BN/jqDjyqUFFVk2jv9SvbIcq2
	 yW7MI4VhHPR2Y4d3uRmdWCkU57WO5xd7KC//FuanwGHUTUEYAxIlxzBck0ff6vCPlHr2C
	 wEBaQDnTrnverMho/1YEEUMEUv+y1hCVfbtaLtdLak5ZN5BNbIWjnltQDGZfxqDs/UDG5
	 lZmgVB6e/yP3nYZuzM643/vnOJLm4VtuStcnQuMRP3mQFd+EK9MeAr6e7s5T9O7Q56A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796702080;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=qvgG0SdR4ccSHcduHgUxQnFFDrfO2tVduOMegMAxFwk=;
	b=iHtbSZNn7CJ39KCM7x2NStdLFA5bYzypuQYgos7pRetuCjxeIvtb693BcLpqRlUu6Ovb
	 jxlrVHu0+81z/JbznSC9Bt863MduD+XiznFn+LMa/XP9rhAZVUoIjWxBID/TLnZ0N+Rhw
	 nOFVYhXxAN4t7PC3s2hCvUQiOY0ylYTGQ9U6OMARQWILPBWoaSBN6iat7x0TN/TNTbGP4
	 w4LoysgQyYgSv/vClFuqeh6VC9puUjEjHmgdmJvsr/SYEmKerICDIKR/PaUnZYhnmZqEj
	 /P+dl19z9UUuubhbbeKIzn71Ct4CzLoM9kIMMXH95BaxYv2jHAtHFg74A8dtAW38zGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sYhix4E4;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 773D7606A31D;
	Tue,  8 Dec 2026 03:54:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 773D7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sYhix4E4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Sender:Reply-To:Content-ID:Content-Description;
	bh=qvgG0SdR4ccSHcduHgUxQnFFDrfO2tVduOMegMAxFwk=; b=sYhix4E42BI530kEWKsvbToeqQ
	sUDMDGA96ZAWUbboNct5lIFkqStZQmTKIkFrj6mDNwbpeTx3UEUAKRphYrO3ethUxaWVgw77M41KG
	VdB6Ua8K/+JlD0p1Yej/5RlGVoKGly0mBuqVkmfYaC8B9dWMZXCGeevvcMSrEmhO8UA8424e2lecD
	xpt5J4kiHQcmXY1iB8SuwveEP09GNTuq/Z0CQj7MSp8+UBpdSvcwOsjD1jnJ0tqdWcM7JA1y6Tw56
	OjdYHI/EXcj+kphku+oTiazpun/Yrya8Cf91uKu70Txbw2wdTDfJhQtRMIIH7oEjJMeyGSufwRu6K
	ujzN1qIQ==;
Received: from [50.53.43.113] (helo=[192.168.254.34])
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xamHl-000000087mM-0B5m;
	Tue, 08 Dec 2026 03:54:37 +0000
Message-ID: <18be602d-9dc1-4b97-b8bc-0cf76e24e1d6@infradead.org>
Date: Mon, 7 Dec 2026 19:54:36 -0800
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
Subject: Re: [PATCH] watchdog: it87_wdt: remove documentation references to
 removed module parameters
To: Ethan Nelson-Moore <enelsonmoore@gmail.com>,
 Shuah Khan <skhan@linuxfoundation.org>, Wim Van Sebroeck <wim@iguana.be>,
 Guenter Roeck <linux@roeck-us.net>, linux-watchdog@vger.kernel.org,
 linux-doc@vger.kernel.org
Cc: stable@vger.kernel.org, Wim Van Sebroeck <wim@linux-watchdog.org>,
 Jonathan Corbet <corbet@lwn.net>
References: <20261208033612.54289-1-enelsonmoore@gmail.com>
Content-Language: en-US
From: Randy Dunlap <rdunlap@infradead.org>
In-Reply-To: <20261208033612.54289-1-enelsonmoore@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/7/26 7:36 PM, Ethan Nelson-Moore wrote:
> Documentation/watchdog/watchdog-parameters.rst documents the parameters
> nogameport, nocir, and exclusive for the it87_wdt driver, which were
> removed in commit 1d7b80394c48 ("watchdog: it87: Convert to use
> watchdog core infrastructure") and commit 893dc8b5c978 ("watchdog:
> it87: Drop support for resetting watchdog though CIR and Game port").
> Remove these parameters from the documentation.
> 
> Fixes: 1d7b80394c48 ("watchdog: it87: Convert to use watchdog core infrastructure")
> Fixes: 893dc8b5c978 ("watchdog: it87: Drop support for resetting watchdog though CIR and Game port")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>

Acked-by: Randy Dunlap <rdunlap@infradead.org>
Thanks.

> ---
>  Documentation/watchdog/watchdog-parameters.rst | 7 -------
>  1 file changed, 7 deletions(-)
> 
> diff --git a/Documentation/watchdog/watchdog-parameters.rst b/Documentation/watchdog/watchdog-parameters.rst
> index 348229ffcb43..140cae872cf2 100644
> --- a/Documentation/watchdog/watchdog-parameters.rst
> +++ b/Documentation/watchdog/watchdog-parameters.rst
> @@ -267,13 +267,6 @@ it8712f_wdt:
>  -------------------------------------------------
>  
>  it87_wdt:
> -    nogameport:
> -	Forbid the activation of game port, default=0
> -    nocir:
> -	Forbid the use of CIR (workaround for some buggy setups); set to 1 if
> -system resets despite watchdog daemon running, default=0
> -    exclusive:
> -	Watchdog exclusive device open, default=1
>      timeout:
>  	Watchdog timeout in seconds, default=60
>      testmode:

-- 
~Randy
