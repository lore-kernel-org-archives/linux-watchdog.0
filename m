Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743775;
	b=N1pV8o1E8y1pJ6ovzswfh/UMly83V8E38ewqNd8P+ovnxVlqrlDJCMPoHY7DKuwqZ+3H
	 X4u3NXiCFzwOqj1PMOA6iPUbsRi+5mABf/VM1CqcfNPLUQKubTHSoTm5dDbKspESlngZj
	 koE+AzmhZJDnVSuP7rfmxn46eiPI0kVefkyHbWcwgcOpggycXt37sxVDhpDtH28GyqHUV
	 +0ptgPovjR8H6Mxza23PiNkFuLirHtMBxgCVkFyWGLcsQ6n62voNFXNOgfyhtB1hUZAsa
	 zfkCdn+zuwfvaFGdUbdbAjbU2VT2IF2u/H1tci60KtqsQz/MHI4HWymz8jdHLXO5GxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743775;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=OPIppy7qyopCthZCsZ3fBvbNWHMx9SdaR9Bbdnrg2KQ=;
	b=4WNEBA7ybUz9O3YYr7DLH7OGbwgF9e6m58XGyf3R3GVixbOxAbly8Q/kDVOJzTzs5abL
	 U6DS7YFPqkEVebSTopve2Z4GXg3TYqbQ7NhYFwIQR/tK5vN4s6IP37Gtz9WHiWLnMYs99
	 FLqueKumOVQq9ve0uBOAc0Ps+pByH/AHXlrzACFDGg0W1Z9jYoGya1PO+YFgnk7ADf8iX
	 s3vcsoFcO6W2R5J/HuHzAJi4UUcHI5PlBw7IqBu3RLoqwBQIZazbgzpCaXfMaMFIXs3Hw
	 Nj3xIxFpST46fWc89OU4u+OpOl0rGItVVpmCW+vdne35JeN5Ro0IfHbmxVY2IOU9wxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=tSObDG2X;
	arc=none smtp.remote-ip=35.89.44.39
Received: from omta40.uswest2.a.cloudfilter.net (omta40.uswest2.a.cloudfilter.net [35.89.44.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8BA8606A31D
	for <linux-watchdog@vger.kernel.org>; Tue,  8 Dec 2026 15:29:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8BA8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=tSObDG2X
Received: from eig-obgw-5004b.ext.cloudfilter.net ([10.0.29.208])
	by cmsmtp with ESMTPS
	id agkexRrT3yb4Yax8IxuiNK; Tue, 08 Dec 2026 15:29:34 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id ax8HxyyVwDPUgax8HxsW4i; Tue, 08 Dec 2026 15:29:34 +0000
X-Authority-Analysis: v=2.4 cv=LeQ86ifi c=1 sm=1 tr=0 ts=6b18225e
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=JfrnYn6hAAAA:8 a=Mm9pdFmBnFCcgZw1GDQA:9 a=CjuIK1q_8ugA:10
 a=1CNFftbPRP8L7MoqJWF3:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=OPIppy7qyopCthZCsZ3fBvbNWHMx9SdaR9Bbdnrg2KQ=; b=tSObDG2X8SAfjjJEmSs1QFDAK9
	jsnb7d6C9hDOLelyDmIsDZ+O3OCT9fT1glFuiIFlKDmTj11/7ROCo3iVtic/aD657PkA9PK4WZSAy
	ahvpIDxCpp0ASmV6Gt+NexkpHFnVLkfSaW3MmezhLukyASt6NlDvE7SNo4WEqz/E/WQPrn+QsRbjO
	ooaed0jvW2J2VK4mUkv7CSoO2dk/TSRSFLLso/6w+JIqRLmqG9MMl05qgCVDYrtFjEXnLhdzO5sA1
	efNoE3ewz5qqFUCG2LxYaNCU4B1wU6TLe7gKxBE3oRHo2XIUcanYgnpDwLDpoRXtJVBES8e1qFXbQ
	9RigB7/w==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:39370 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xax8H-00000004Kpy-1F9U;
	Tue, 08 Dec 2026 20:59:33 +0530
Date: Tue, 8 Dec 2026 07:29:32 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Ethan Nelson-Moore <enelsonmoore@gmail.com>
Cc: Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Wim Van Sebroeck <wim@iguana.be>, linux-watchdog@vger.kernel.org,
	linux-doc@vger.kernel.org, stable@vger.kernel.org,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Jonathan Corbet <corbet@lwn.net>
Subject: Re: [PATCH] watchdog: it87_wdt: remove documentation references to
 removed module parameters
Message-ID: <14302aa3-003f-4cd9-a650-c24a82cd1a8c@roeck-us.net>
References: <20261208033612.54289-1-enelsonmoore@gmail.com>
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
In-Reply-To: <20261208033612.54289-1-enelsonmoore@gmail.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xax8H-00000004Kpy-1F9U
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:39370
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 9
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfMhcdIb54A8CyoHJ+oVGzdTysHDNnnQh8L6QpY/CFhH06yYbjDtItjj7IKvCACuDJw1MPU/xDtDlCYhb0ZPMqkQuLoI4DuMCORNqPFfBmKnr0luU53b2
 yc9QlB+FRzurq6PukOI8R6AOIU9kiqGOYD51kfvq4ZRQ9pqdrhgkj2iC31jOW7T+8/nSCcGkJF+GNPtqVEbNvfdue4K/W1Zl4ljUgU275c3VyjAgDo8RlLnh

On Mon, Dec 07, 2026 at 07:36:11PM -0800, Ethan Nelson-Moore wrote:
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
> Acked-by: Randy Dunlap <rdunlap@infradead.org>

Applied.

Thanks,
Guenter
