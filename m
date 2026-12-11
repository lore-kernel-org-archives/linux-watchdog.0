Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998471;
	b=0yh03r3uIOj7AofWLQBEJGI61hQYgs7Nv/IPuCqtk+xQnTLSF0pDUNBzclDeLOkC1Y/e
	 aC2Di/jPiXo+a1OaLDfdAGLJnsz2scYc9yOjSjpJUWR/8GdDHl0u+jgTWTezM/gqbN3Ug
	 Ym+JJPP6pKYEX7WLH5J7K+0wvrRNg643otO+QfJ+miXlghkB9kRBelO1VNNAYGsEwFQtT
	 eMGUoEx9l2qOfQbA/Hu8hbDZ+dLsOnLelZ+81acBtnq+FzWD1MqIxmYxgxm65tKVRZN4F
	 q6CBhjOJXgwQJGjJfGr5cW+kgtF6SG7YG418A/9iimMD9/83eDMAkhL0PQpYF/4Q6rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998471;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=2e+c3ZlvSPOeti8YPYfORt0P/XoJp4zjmQNO5ZygEu4=;
	b=zkvpT1K+pEfnQcBBV29C/PnyvT7+Mz9QBtDt2ii++7kHl63bp2QTz+cg8a55ptDxYTLm
	 WCobznlCY0uGwT8X2xsdvbQKrimOlfizGkWiPzNb66p3uPU4QdmgsO+lkB3ViVP5TGd4f
	 utUlHiYFOPqbhtrANPwwKI2zhDIMgLq54TVC/GSdQv5xL2wqkQeil07YQ5g3gzaV4kCHf
	 nvQMFhZorRl48K/C3VJEQ+maSng948gYKbP8vs4YHn4bA6L46nuXtCmFseeKPpdwoIOVq
	 f9MjxuNN/Qu4rdLOYQEB+HxXxtTZYTPCCQ+rzeZiZym5ibhHNrcb5dA0bqwhpTxHiFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=ZLkGVVFm;
	arc=none smtp.remote-ip=44.202.169.35
Received: from omta036.useast.a.cloudfilter.net (omta036.useast.a.cloudfilter.net [44.202.169.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBCAA606A31D
	for <linux-watchdog@vger.kernel.org>; Fri, 11 Dec 2026 14:14:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBCAA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=ZLkGVVFm
Received: from eig-obgw-5003b.ext.cloudfilter.net ([10.0.29.155])
	by cmsmtp with ESMTPS
	id bxpvxWnbo4vCDc1OHxhuAy; Fri, 11 Dec 2026 14:14:29 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id c1OHx25ZthDA5c1OHxXWG0; Fri, 11 Dec 2026 14:14:29 +0000
X-Authority-Analysis: v=2.4 cv=DLaP4zNb c=1 sm=1 tr=0 ts=6b1c0545
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=EgahoUkMAAAA:8
 a=mYqEo3hWpXNDBBcu6aIA:9 a=CjuIK1q_8ugA:10 a=D2SkTF70-_n5gOfERQdM:22
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=2e+c3ZlvSPOeti8YPYfORt0P/XoJp4zjmQNO5ZygEu4=; b=ZLkGVVFmbuVgDs96m/mDMezrWq
	RYU7mUJU5ovsH6cORAIfkkMP7AidsuzttwFZsx2E5uZVWmx0PhDnRfUpdfFyuf8e/QLsDJWVccoj1
	5HvRQ3sAAsuyVT0URdKiY80BDfy7bmsqYQRDUXm+E71D1tkZiFo6qL3GfMXR0jpTiwEVD52/f6oNc
	T8NhssLejb7ekCeuUxJhHT6yqqurlLP4yrKwpZtdcAlKg6LqEatr9ffXjMktsB4OV4bc2XVWQEGr7
	l8PqUZ/97ObdgQ8+0FDDqV1TzH8uN0eCSX0dsFXGKDOM7F2Kcd9VsKaaz8N5jpfTBrAvPiZ6DoJTq
	utETBFJg==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:43564 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xc1OH-00000001OMY-0JBm;
	Fri, 11 Dec 2026 19:44:29 +0530
Date: Fri, 11 Dec 2026 06:14:28 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Guanglei Zhu <zhugl3@xiaopeng.com>
Cc: wim@linux-watchdog.org, guozh23@xiaopeng.com,
	linux-watchdog@vger.kernel.org, joel@jms.id.au,
	andrew@codeconstruct.com.au, linux-kernel@vger.kernel.org,
	Liu Chao <liuc63@xiaopeng.com>
Subject: Re: [PATCH] watchdog: aspeed: bound the timeout before programming
 the reload value
Message-ID: <bd189864-6c72-42ef-bcfd-9715b8f1d55f@roeck-us.net>
References: <20261211101657.1859918-1-zhugl3@xiaopeng.com>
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
In-Reply-To: <20261211101657.1859918-1-zhugl3@xiaopeng.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xc1OH-00000001OMY-0JBm
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:43564
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 33
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfHIAzDnVtvAAAJFKSVcrs6E/Xc+zmZXlWN5UDLDAqhncX48bh+cZGMf5ikOoSJ+Yf+XKCRGbZ5KecLGVXzxTBCkxBgaZ+OWndj2206uzO6k2ZnDPBbSO
 VHNUaI2/0ERw16Ci8z5yKhqS3y5GvkjJSwIyzwhhN6tEfKRE2qAVQtAJsuv2z6j+W4b4ns9rctAjxvfBuEIbXEeCTT7Xbq1OVJa84UoEFDBQgPWb7iliRvg1

On Fri, Dec 11, 2026 at 06:16:57PM +0800, Guanglei Zhu wrote:
> From: Liu Chao <liuc63@xiaopeng.com>
> 
> aspeed_wdt_start() programs the reload value of the watchdog from the
> timeout in seconds:
> 
>     aspeed_wdt_enable(wdt, wdd->timeout * WDT_RATE_1MHZ);
> 
> The driver advertises max_hw_heartbeat_ms, so the core lets a timeout of up
> to UINT_MAX / 1000 seconds through and expects the driver to clamp it. The
> register holds 32 bits at 1MHz, which is exactly what
> aspeed_wdt_set_timeout() accounts for:
> 
>     actual = min(timeout, wdd->max_hw_heartbeat_ms / 1000);
> 
> aspeed_wdt_start() does not, and a large timeout makes the multiplication
> overflow so an unrelated reload value is written when the watchdog is
> started.
> 
> Clamp the timeout the same way as aspeed_wdt_set_timeout() does.
> 
> Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
> Signed-off-by: Guanglei Zhu <zhugl3@xiaopeng.com>

Applied.

Note: I added Fixes: tags to both patches.

Thanks,
Guenter
