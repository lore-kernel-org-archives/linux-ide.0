Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796619296;
	b=bnZSEleWoV3NO4P2L2piiayCGM0Qj44JQKCcoT387QHxfqIM2tT9/q9I5ze9h9Zg3SZl
	 81Ckyg6tUY6GzP5OnIc33pgcZGuY2HloFm14UdxHZNfz5hxNQtJ4Eokr2d6ZfzDApJDlA
	 KyB4q2Rr4ukFJrRrBc48J3t9O+0XePvbVj8fAc7e1vwtHEx61DWk8ETCvNQYI30vlP+x4
	 C6O/nKccxKe1BTJ3ZaybDAspqW6vaszcBtkoeZTAAGgePJ0u7uVDXFiT+86ZYsNXM4IBc
	 ayb3cTSAGC+mLgsimsUr1cFeSryUiEZvDA/20juSQRK6Ey7aTfeM3u9pEkuuc71SGJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796619296;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=DTsYBpHey7XFXCfi8vMdQ+4baYnz++zH8ah9T5ybztE=;
	b=soxTum71IoMon/9W73zjx5hUP2tyzUpe+Ld2Outie8Ins7PTHOfyRn/CgPLjuiNpLvKf
	 fQEuqyyHQvoHk73UhXDE5IR0xBf8Rl5lOmNjEGsB4tltPehn3JAHdxUkLmX1VkA6b2GEE
	 4v0GpupYK6twh0Y6R53AbR7pYFs+Y4q23v1tYwdfWKgR/7FSpGWKM2vU2cozMdG39qMqZ
	 ELwWTakP+E+e7byCUNz7raKQkE+YPks/hI88wDLpw1DE+HXha+A4HrgtZ1EHZ5cua8hNa
	 Ffem7mMIDhJlrrn+vYWGeKQKqNXqKsmz4QAjFgAu3Ry5OZhEEsPkC/QH553iFPnPprA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=igV45O8w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48FCD606A332
	for <linux-ide@vger.kernel.org>; Mon,  7 Dec 2026 04:54:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=igV45O8w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5EAEB1F00936;
	Mon,  7 Dec 2026 04:54:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796619296;
	bh=DTsYBpHey7XFXCfi8vMdQ+4baYnz++zH8ah9T5ybztE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=igV45O8w41KoaCkHX1ff7qqw8r0VC+CxY0IkWxrkJDfiKpUoIKJFOCMUAmAY3buN6
	 Unc5gzYWE+mL35wTUTgGUb4RusYrHclT+eHYXy6rTDj4RPOP0mHnSp+UhPsFv+VVAI
	 hdlsnAOE/sbbRje34atZFLnv9xop4IgTSJH+jeADFK1JTfDVDCq3ZRQ4sXFTp4/nIb
	 e/I3cAwu+mQbZJiDO1xEGo1lRZpQvqnJ1pdK4Tq++cbHT2HGC+B6HxHie6AuNZslEp
	 LnAodRyyBZtkh3N95Qv18I/CpXGijc9N7jj2Nv5LZRmlSZXlFWvdGybK7I7uFtIB1h
	 lAS8rILijuFqw==
Message-ID: <1021abf8-322c-483a-ad15-eb051cbdbb48@kernel.org>
Date: Mon, 7 Dec 2026 13:54:53 +0900
X-Mailing-List: linux-ide@vger.kernel.org
List-Id: <linux-ide.vger.kernel.org>
List-Post: <mailto:linux-ide@vger.kernel.org>
List-Help: <mailto:linux-ide+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ide+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ide+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ide+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] ata: replace GPLv2 license headers with
 SPDX-License-Identifier
To: Ethan Nelson-Moore <enelsonmoore@gmail.com>, linux-ide@vger.kernel.org
Cc: Niklas Cassel <cassel@kernel.org>, Viresh Kumar <vireshk@kernel.org>
References: <20261207032825.18486-1-enelsonmoore@gmail.com>
From: Damien Le Moal <dlemoal@kernel.org>
Content-Language: en-US
Organization: Western Digital Research
In-Reply-To: <20261207032825.18486-1-enelsonmoore@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/7/26 12:28, Ethan Nelson-Moore wrote:
> A few files in drivers/ata contain GPLv2 boilerplate text in their
> header comments. Replace this text with SPDX-License-Identifier
> comments. Also take the opportunity to remove the file name from the
> header of two files, which is bad form.
> 
> These changes were largely scripted.
> 
> Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>

Reviewed-by: Damien Le Moal <dlemoal@kernel.org>

-- 
Damien Le Moal
Western Digital Research
