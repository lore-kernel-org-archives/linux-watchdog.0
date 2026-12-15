Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797355652;
	b=s0jKp/8Pk3PIGJ87qFEs/dTwnd/viKCSFz5snh5pJcudSxv3cYGLb9gj0qWMQUx3mqbk
	 ZkxNooQTxNKce5KJd/qSUi2qHf1onH4h6xGIMca0j1gAOmy0K4LzVsqpsL4C65MIzn7ah
	 LQsdUjLfaxq+4mbGlj/zatBYp2XyGZ+npVHkDa3LutVPJxVz9RkxVWsRyP62XNbANt/RY
	 za1fFW9JUyFtFk1DzJJzibUigVTRu1LcAj+i5SYcKz971xmMjOi5Tlm0bBRoKdOc5axNB
	 7Qx0ly5tJUB5Tk4wSjqE5+VtVwf1jKeSLwAro6ogxtbYKZuc+VXscBkC69Zwz23arQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355652;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=vpy4QBOj5mJ5duw1IN8DmjrYY/W1UQSrJD4sv1Bc+OY=;
	b=2945pJrD8hahqwSLZEQ3DHrCnsOTr0THYLo0IfjKIHqfN92I1zZTCV15bVCf72NQ2MiJ
	 wpnn9FPf9XqV1+irQnLyMjbUxWhIm47qYNsuePzicXvly3zJiOWAJisCeCRcE4uKo4tO2
	 B0aBNVQylx+pK1XP4cQeBl9ErEwWTjbu2l2FOuMX41iapiBrK7LJ+Zs0Rcj+jnczYh7WD
	 P0Zn0wIETzS0M2BoeKHvvkmYnB6hvTLQYv3pkfWwB27Zg9a1N6xCSCePMFV6meccZZAch
	 pYokpfUH5LSYxqF6JTYZDMFClT8j5zK2qD+5NU72oA1JNVmDCPEATIlPlg8cR2UumQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=l6SBcZuK;
	arc=none smtp.remote-ip=35.89.44.35
Received: from omta36.uswest2.a.cloudfilter.net (omta36.uswest2.a.cloudfilter.net [35.89.44.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E069606A324
	for <linux-watchdog@vger.kernel.org>; Tue, 15 Dec 2026 17:27:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E069606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=l6SBcZuK
Received: from eig-obgw-5006b.ext.cloudfilter.net ([10.0.29.217])
	by cmsmtp with ESMTPS
	id dMW4x3xWcX1kwdWJHxlXck; Tue, 15 Dec 2026 17:27:32 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id dWJHxpMhsZHbudWJHxuYyL; Tue, 15 Dec 2026 17:27:31 +0000
X-Authority-Analysis: v=2.4 cv=ML1gmNZl c=1 sm=1 tr=0 ts=6b217883
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=EUspDBNiAAAA:8
 a=pz7N0a1z8-a1ACR5OcQA:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=vpy4QBOj5mJ5duw1IN8DmjrYY/W1UQSrJD4sv1Bc+OY=; b=l6SBcZuKYycb+8Jnu0HrD0nL/R
	ElvR1wg0xYlJ/YwCCpMPgTBTNCZXkJF447ZLXG9el6Zq5Mp2+ZiK6q9W/dW3n6/S+tCv3iaUg+gES
	jkGqiEp6RYcPS8fLgsII6n+W87nTBVsZr3z3uE6HynYuwTDY3xWVXNqz7drigkKy6wTNr7esEplu4
	n69cP4ORmTPV3W2S5ZMHNL/gWlo4R7Q0Nz/Iu8cjnisFW9D9/Kws60MhRujTPAURn4Yr9532D+fa5
	UrEwzcgMDzsbDeXAJJr/iYNvt8oNCNYlLu+jZDDL1BfUZQUG/4DwhKFc562QcvSu3M0e+rBv4/dRL
	HkSaSVNg==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:51450 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xdWJG-00000001KLD-0ybQ;
	Tue, 15 Dec 2026 22:57:30 +0530
Date: Tue, 15 Dec 2026 09:27:28 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Anup Vishwakarma <anup.vishwakarma@oss.qualcomm.com>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>,
	linux-arm-msm@vger.kernel.org, linux-watchdog@vger.kernel.org
Subject: Re: [PATCH] watchdog: qcom: do not modify the platform resource in
 probe
Message-ID: <f996153d-6e29-4b18-89ce-121fb839cccc@roeck-us.net>
References: <20261215-b4-wdt_cpu_offset-v1-1-8708f71dad29@oss.qualcomm.com>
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
In-Reply-To: <20261215-b4-wdt_cpu_offset-v1-1-8708f71dad29@oss.qualcomm.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xdWJG-00000001KLD-0ybQ
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:51450
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 17
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfOuTY8FIfDWk90sRoI1b/vyHmTV1s2VT1qpGX3NLueZ4RqvoH+IDJHKnT5JKPge/uYcm6XafIQCDTz2n33mW5ar2vad4I/8IurpwGnkEenYj5/+qfzzq
 huTre6CKjipqDdwufzsuWgH/mR2xoGwk7x839pKq3sBy+/UHKWfYWPmujPneOH8NzRV+1cEinLR5Bazs5o0qQp+TCG2NYEFv2T4D3RQxC/vJHCYBB0V3ponF

On Tue, Dec 15, 2026 at 09:37:37PM +0530, Anup Vishwakarma wrote:
> qcom_wdt_probe() adds the "cpu-offset" property to the start and end of
> the platform device's memory resource in place. That resource belongs to
> the platform device and outlives any one probe call, so a second probe
> starts from the already shifted range and adds the offset again: the nth
> probe maps the registers at base + n * cpu-offset, and the driver then
> accesses the wrong address.
> 
> A device is probed again after an unbind and rebind through sysfs, after
> the module is unloaded and loaded again, or if probe fails after the
> resource was changed and the device is bound again. The driver is
> tristate and does not suppress bind attributes. The SoCs whose device
> tree sets cpu-offset and provides the clock the driver needs are
> apq8064, ipq8064 and msm8960.
> 
> Map a local copy of the resource instead, and leave the platform
> resource unchanged. The first probe maps the same range as before.
> 
> Fixes: 0dfd582e026a ("watchdog: qcom: use timer devicetree binding")
> Signed-off-by: Anup Vishwakarma <anup.vishwakarma@oss.qualcomm.com>
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Applied.

Thanks,
Guenter
