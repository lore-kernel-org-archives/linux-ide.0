Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798551559;
	b=yPF7mzgWRrW+9Lf9jOac2zfszJxTvfOrSW6SGk4P1iOM3HO18QS10paoHkgWUkZ6NtNR
	 uj5npZPK6kQvdnV7h03JzqaAPMkradGTsMoajp6x7sXio/3dBOZkR0Ep4rH+IbLscE/JS
	 YX1CStPYF9VMxu3yOGFztRjGdEXDheb53EkyL1J+mYxT/6v3m7JqL6ScxIa65c1vdQgdh
	 gYfkHoFkFdAI8nN54271uO+7hsJmi6sTvRLuzkF9HuWrY2uLmjsRZh/AM5Ojrwq9TSsx3
	 tBsmwDr3ycRBHExx+B6cP8smu7xfdTlKcOtzCDl33KkvtcK95hee1YHyW8tSaUpQIdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798551559;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=EJVmuOZoa5La2TR1a+VhvsLlG5aKLWQuiUxYuHkXIss=;
	b=JVpNyyJ9cpEqLFGpZ8+WxYaRNjrftsdgB9RhnH1bUItolYWFV8tIiSoIwKgXxFr0F75B
	 BvFljyGuMIKfU7IgZR7xbpflhMwyiWTOn3Xz1dPLnHXsLoQxa9GDuUvbXdnzv6xqCMJuR
	 es64E42K3+vhEZLufSGCCFy2s4Nu6vP2ZZNWCxtlUupIrEipsW0KvyOMYbESGW9oZmbAB
	 nmb+9Lz+YnD6i9mDWWmF8bXKDYDRdLOmkSzAfZ8K40GSLaEM55hloTeQrVTifnLwwDyIy
	 35eMEuUonO2afDl2jpZnKfvMXUZZxSHjFjs+V2B8+Y6pXBTTdq16dMU5o84irurpbVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=fRAqEZKb;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8016606A31F
	for <linux-ide@vger.kernel.org>; Tue, 29 Dec 2026 13:39:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8016606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=fRAqEZKb
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38ab8092b33so9619343eec.1
        for <linux-ide@vger.kernel.org>; Tue, 29 Dec 2026 05:39:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798551558; x=1799156358; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EJVmuOZoa5La2TR1a+VhvsLlG5aKLWQuiUxYuHkXIss=;
        b=fRAqEZKbTPi0xWsbJfGpFjXRKu2BajJDXCmu0TLlLC5JnWblhacvV/oekz9NsAT8T9
         Sjh+1EPWGf7ZE+/s8OSR1YkSX+rIF+CJypSPoZpyhokaWJodyKmUAuSAhOvQrShoNlUy
         wn0vriVBsXrAtXUqBAWOl218ewqIb7VmGHPgWKN3l7HSzyh6PAyiOxU3sJOPWFmxI71z
         sVE7hD7bQyDy/0y3lnYc5Ni6CDC/jid1/AM5qfR1jxxSintjfNXV1aEnGxnDG7390u7t
         gXgdLWr/9UAgc3HPofJhZHFadChqaHYHxv8Ck0eMpCkllgzMfWH2J/1LN4V5rTOoiYYx
         +LEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798551558; x=1799156358;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EJVmuOZoa5La2TR1a+VhvsLlG5aKLWQuiUxYuHkXIss=;
        b=151ztubcefLlUSRppS7TmJrw1YHlwnOAZfPODKW6yRMteRmNE+7MXlMigTc5rcDZtT
         veEwMUbsuzwYHTmK3+V8Fl5DAWqAo+YvwFDCFWS8ZvE9xdPjtMhgNl/X9TrF5nUW24Ea
         kQFSRDUfFUT+h/Oxw2jYINwE09ZU22WYcRg6OEHFFqTYOYBeZWb4cpgJSoVlI1/IUT59
         7jDPH9AINMz21NbHVk8rSwHDmfB5Sovaou4HTGYo4mdS6gaGNsWN33h8kxKw5l/ldjh6
         xeX8VJH9+h9ORtT2QAcMdD9XK+ic+RwE4+Ic9FRFecxb6eT1fE9NQuPXFmRo/cvmP+G2
         SvNw==
X-Forwarded-Encrypted: i=1; AL+hErGu/JWerda1JKXiRqmaF/KqE7qTnWwEwJXUPmq3B6L9jjGYJB6tQ9FA5739Cn2zXFSVSjrqPZsVt2M=@vger.kernel.org
X-Gm-Message-State: AB4q+uGCYrG9ueYWZT2kBw/RnrDugje8vYp7Thy+G664/+P75Pd3bV0s
	/jDl7W7QJfsK82AY197uHJu1kINbpdl2Fs1vSQnf86bu/B4BMZ8OmAwZg+NtKLy+rZw=
X-Gm-Gg: AZFdTZeS1xIibHuF0EKYVukteqKRaAPDDOjjQLHRZJNQ+FtaCQaUq2iOXhrEl/M5dXd
	Bl0Whbr7sS70U5gMeiM78NKISQi+PLkm0/RXIuE7vbUPovZiKz+wuYaWGyGDZRr+12Cwb/qY9DB
	Eda7seJMRkDPhSf0d/EjLDVh1S255awM3YABM+65vwnWA3vrW7PofZUutkl5E6uDoFzW0rl5n9R
	Gu4pJpPc+PH4+B7NfrKp/zipBCFnT8DpDwq9cM7ud1d5BfrRRSedp/ZNHQN3tM/4xUqX/rd8PLR
	GzDGIPL84tfYaHWDaRhjU/vJJEwZz0mR2cKQTaRqmDrpuJqTwX9ngNWeVTTnQ8k6ulLGKnW8wJr
	Z68dzBIuvQzMytGCf98tuwCO+zwpX2NFAhYrxqa+zXjSe2jd8hIPFRPe7pHJoWKhT9PAseiahzu
	MkJQpdD5YxUSe7lZQsHhlpu/57gbk+Srsh0qren9j45v9oTWvcN4qwMn6l8eUQrRfLl97CBQDNs
	hg4R6F82tLFVAhkRKXEtwL0iyKyDyXNSYAj2VCtvhCDxJY7XmxcidCRMbi+JZ6WcKUB7F3TOj9o
	MMSZrf2uPFelxBqVXXCl+qLJmiHWAk82UmkYaEi881SIi7uSeeQU+/Tcc3vD80VO2BBxTLW2G75
	rD3Xt3AOeeoQ52oCGChAl0g7QQ2uK6OaRZ5H+dSp/E7yAoKCHbogL74eaP5FD9kkTlssIPAaNru
	qNs7JUA0HMmvn24AWDOg==
X-Received: by 2002:a05:7300:fe0b:b0:38a:a795:b881 with SMTP id 5a478bee46e88-38b278b2660mr32392486eec.14.1798551557581;
        Tue, 29 Dec 2026 05:39:17 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d065532a6sm60608043eec.25.2026.12.29.05.39.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:39:17 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: David Dreschner <kernel-2026@dreschner.net>
Cc: jack@suse.cz, dlemoal@kernel.org, cassel@kernel.org, 
 linux-block@vger.kernel.org, linux-ide@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261224094135.3646592-1-kernel-2026@dreschner.net>
References: <20261224094135.3646592-1-kernel-2026@dreschner.net>
Subject: Re: [PATCH] blk-mq: release driver tags of requests that were not
 dispatched
Message-Id: <179855155692.250368.12333897620368761691.b4-ty@b4>
Date: Tue, 29 Dec 2026 06:39:16 -0700
X-Mailing-List: linux-ide@vger.kernel.org
List-Id: <linux-ide.vger.kernel.org>
List-Post: <mailto:linux-ide@vger.kernel.org>
List-Help: <mailto:linux-ide+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ide+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ide+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ide+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

On Thu, 24 Dec 2026 10:41:35 +0100, David Dreschner wrote:
> Since commit 613471549f36 ("block: Do not pull requests from the scheduler
> when we cannot dispatch them"), __blk_mq_do_dispatch_sched() allocates the
> driver tags for a whole batch. If the driver refuses the first request,
> blk_mq_dispatch_rq_list() releases only its tag. The others go to
> hctx->dispatch with their tags.
> 
> If another queue that shares the tags becomes active now, hctx_may_queue()
> allows fewer tags. If the other requests already hold that many, the
> refused request gets none, and they wait behind it. The queue stalls until
> another queue is marked as idle.
> 
> [...]

Applied to block-7.5, thanks!

[1/1] blk-mq: release driver tags of requests that were not dispatched
      commit: b34a79b9d608b825670f608467e2ec06ce7d7303

Best regards,
-- 
Jens Axboe



