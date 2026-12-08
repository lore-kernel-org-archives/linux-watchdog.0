Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744702;
	b=nirQDdF9LkgcxpP9m63pOSHvIXCo2uCBJg+6KJaipIxJr7HQwcHDGX325M2KdK88Itnn
	 MJjvJ1IEGCfEW+AVP0J0pNnr5h+PwntCi/Xn33EB3AORvhlDqD7FhwLxntyJ+CbAdjjbE
	 eTsf4enbS/DkQm3wziRIzJLML7T6gk7BqW8HjSpCj6TshNnk1PM3+kCJp9zDT4st88rzT
	 olQQG7j0IzHF5J+iufKJPlwhr+0j4skCgdI5AceQWTmEFmH0zIjY5NmI9PqdQHmRrtZem
	 frsbxT+sNeToHTgtG2QnOz7QDWSl8shfWRIcdFOelmoQp2zPrgcCUW6ixR1ytvBYLgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744702;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=DC/PE0rNhcU20eNHTz0w8q90PcrFqSeIeOi+F9cx650=;
	b=ObyWZwQWqwRfjRRJVC4BzWtBEgiLz7BIWyD2WnnTDpYAgZ7JlFDu3HYjCHzFC2hqlDdV
	 YM6VL+G4Wf+zL/GSYcx93vtqi1PnbCJ8MVtWfQYEFbv5Wxn2q50Qk4Wcwbl6Zpoy02Hdo
	 Mix+VObbqNLnAp8WLPS9TJg6kz92+fHq5lOhe+FCmFzttCpOGIi1zRmUDA099AxdzGXwd
	 wN7fh/KQiHKDvTLYfnR282B8J2+MUbwgXxaoYjjIt8NWHwzKLuSSO9sWvLZ3xFJ6gZ2L9
	 6LKecSdJNP+cLwGS1bgwC+l6V5ubgRvEtB/jjqZ7oz+7gMBsT1+DBD7opvPoT8DTQgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=HMqQ+E8V;
	arc=none smtp.remote-ip=44.202.169.37
Received: from omta038.useast.a.cloudfilter.net (omta038.useast.a.cloudfilter.net [44.202.169.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBDFF606A33B
	for <linux-watchdog@vger.kernel.org>; Tue,  8 Dec 2026 15:45:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBDFF606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=HMqQ+E8V
Received: from eig-obgw-6005b.ext.cloudfilter.net ([10.0.30.162])
	by cmsmtp with ESMTPS
	id awmZxBOmDV16IaxNExtd3i; Tue, 08 Dec 2026 15:45:01 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id axNExF7lXI1BWaxNExGrXM; Tue, 08 Dec 2026 15:45:00 +0000
X-Authority-Analysis: v=2.4 cv=a8Yw9VSF c=1 sm=1 tr=0 ts=6b1825fc
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=pYUB3rPNxVkG2UVf4jEA:9 a=CjuIK1q_8ugA:10 a=3T6Gmkx0uuYA:10
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=DC/PE0rNhcU20eNHTz0w8q90PcrFqSeIeOi+F9cx650=; b=HMqQ+E8VeeYujhtC9wYbGADVBT
	QQYT5NieMu5rfW5tAWWxMlG9LQNQF8/lYrUpc3WoUHRtQ1/I/zN5ar2Uu5/vLafYutgWHmaX1J+lu
	7uJejCPOnAWQEblt2o67y7PBZVEtKzpDsTr1b4Orgau+W07vcVeRfr4Rbw8DYZmzQuJz/uI2qHlj6
	OeyyxHbhdgYLrq4KcZis8HxWhoCrOVFC7I9czSMTyYSotn8TcnyiNNYVdi1zjIBxjWSVvN+k8kcL4
	C0wPj/tp061kIfMF0XxpT5p6YjqmMf0/bAmbv4WOM8pKxmaBOMgVVV3ozbZ0b9OPRjUYEiP+YUpzD
	K5Q98xHw==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:42236 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xaxND-000000004eC-2u86;
	Tue, 08 Dec 2026 21:14:59 +0530
Date: Tue, 8 Dec 2026 07:44:58 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Rajendra Nayak <quic_rjendra@quicinc.com>,
	linux-arm-msm@vger.kernel.org, linux-watchdog@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH] dt-bindings: watchdog: qcom-wdt: document the Seca
 watchdog
Message-ID: <2f57304b-bc4e-41e3-a487-cb98c3d79f84@roeck-us.net>
References: <20261130-seca-watchdog-v1-1-594de8ba2b95@oss.qualcomm.com>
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
In-Reply-To: <20261130-seca-watchdog-v1-1-594de8ba2b95@oss.qualcomm.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xaxND-000000004eC-2u86
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:42236
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 58
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfNiIyUT6CzdizCe1cqntyWno+rlHCohO7X+idWykKYQ8IhlDdL5pHTRepmmxDWxI64/1iswutad/Uyugx71f2R3EWxtB+sK019MkQZ5U6ofsKpPp4hmI
 rX+Wq1AYc/7WlCwWYTbVOkgUGbTL1faoBRz9lw69uYdvFsOP5vSwWku3NnB5cMpy2CB8rp1nqPtQsWbBO2I8ShE8ejzmftevgubyr2HrOGAb+iq+YEvUlMMV

On Mon, Nov 30, 2026 at 10:47:35AM +0100, Bartosz Golaszewski wrote:
> Add the compatible for the APSS watchdog on Qualcomm Seca SoC.
> 
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Acked-by: Rob Herring (Arm) <robh@kernel.org>

Applied.

Thanks,
Guenter
