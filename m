Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798268101;
	b=UgX26cbYbdYJcpcu4rDQQnxmX5DLjN+5nsvBzv+2+fQbE+5+l0WoxJ1AVyrpVjWDQp+0
	 KzhSlVZAOEh/gSwqczROnof9Ty4YfXeqRrL4m3AuW8zYZkiWN2qjwXavb89jv5oedYMlY
	 5ZBJxNIUesSTweYn8l1XkFKq9Nwhzc44llyVi/cfwicZuqso752Pbq5lPaHRuYzjOKjaF
	 LWBlNAbot698dU54EVUPDUb/CxMSAh4mJREqTiFEHeNlngqpZYtjyldLAGqLtqZ4m0Or3
	 tIGq6s5YEDdIjoGUQrTroWRjhKfOK+VFI7Xi/veTV3OsSplsIhht9LD5AGI5hu51oRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798268101;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=xJW48rEGRGApvTIFoARhWntg7Nh/oRGrVTu18UpDMO4=;
	b=b2/Y/XEctLFlUbZNrUCzJU9vXHsZJDafptbujpGht16oHj+YP/dtkXRyxXYIYO3hMVIA
	 OInFiiUR316vylLnfu/3pYOig49rs2urCm3fdAjzy8DkgPyKhp8Z6jnkMcskK/IXq0//q
	 3v7nZp8QNeSVcIJ7ADueulkn7zpKsbfKa9qVAl03zE3LxSHfjEIqHYvwHRmO4OylCiBhR
	 7hM479r4DtwbpaMr4VkC6Umls7SlfUnn8PGw4OWK+JxxczCLJxOhI3cfG4ZHz8GPNb3WZ
	 AgPcpgTg2AwfLNcimFa4JsiMOKJLYZY5Qc7L2ZrHOX/scCmxhosNM/KC4L7XEHQjoEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FVKF7ayE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2FCC606A31A;
	Sat, 26 Dec 2026 06:55:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FVKF7ayE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E73F1F000DA;
	Sat, 26 Dec 2026 06:55:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798268101;
	bh=xJW48rEGRGApvTIFoARhWntg7Nh/oRGrVTu18UpDMO4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=FVKF7ayEMX3AEZg6NGzGykv7W2fHt54AFE+PG/44tYFkwU/BEZuZO/9rmgaaOOXZd
	 IFXBXi+vk4N8C4PfNs06z6PKR4VHq7rWGuOj9ensF1ocdh1krTgko0L1W2vpiWxpVc
	 +8koHXzQX3RgYsTFBzzpze/pAsCD4bUbw2/dohVhJ1S6aJ3iu+DjYu9BHMkLAx/wbF
	 P9WyLDWpJIIwm7EYYt0TjZ9xk/AJfEJZpvRaIYtv9yW0AxirSgnbecMs8VafomB6PW
	 SPDgxAG303GVEE0Yjb9P+7/YDbhaQf19w7aGGxm4m8cp6gG1YA4dw+vIw7PL/jdAV+
	 DF9IqsUkNtkgQ==
Message-ID: <f149cb08-35a5-4922-8ec9-69f1b8660147@kernel.org>
Date: Sat, 26 Dec 2026 15:54:58 +0900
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
Subject: Re: [PATCH v3] ata: pata_pdc2027x: fix division by zero in
 pdc_adjust_pll
To: Yang Zi <2959243019@qq.com>
Cc: Niklas Cassel <cassel@kernel.org>, linux-ide@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <tencent_350CA49A66EF7A518915855E7A8B9E85CD0A@qq.com>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <tencent_350CA49A66EF7A518915855E7A8B9E85CD0A@qq.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/26/26 15:31, Yang Zi wrote:
> pdc_adjust_pll() divides pout_required by pll_clock_khz before checking
> that pll_clock_khz is within the valid range. If the PLL input clock is
> less than 1000 Hz, pll_clock_khz is 0 and the division triggers a
> divide-by-zero error.
> 
> Move the ratio calculation after the sanity check so the invalid input
> is rejected before the ratio is computed.
> 
> Fixes: 669a5db411d8 ("[libata] Add a bunch of PATA drivers.")
> Reviewed-by: Damien Le Moal <dlemoal@kernel.org>
> Signed-off-by: Yang Zi <2959243019@qq.com>

Applied to for-7.5-fixes. Thanks!

-- 
Damien Le Moal
Western Digital Research
