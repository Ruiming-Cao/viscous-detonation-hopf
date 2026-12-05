import Round2uBatch1940Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1940G144 : Budget r1940Packed 1940 r1940Den 2304 16 1 := by decide +kernel
private theorem r1940G145 : Budget r1940Packed 1940 r1940Den 2320 16 1 := by decide +kernel
private theorem r1940G146 : Budget r1940Packed 1940 r1940Den 2336 16 1 := by decide +kernel
private theorem r1940G147 : Budget r1940Packed 1940 r1940Den 2352 16 1 := by decide +kernel
private theorem r1940G148 : Budget r1940Packed 1940 r1940Den 2368 16 1 := by decide +kernel
private theorem r1940G149 : Budget r1940Packed 1940 r1940Den 2384 16 1 := by decide +kernel
private theorem r1940G150 : Budget r1940Packed 1940 r1940Den 2400 16 1 := by decide +kernel
private theorem r1940G151 : Budget r1940Packed 1940 r1940Den 2416 16 1 := by decide +kernel
private theorem r1940G152 : Budget r1940Packed 1940 r1940Den 2432 16 1 := by decide +kernel
private theorem r1940G153 : Budget r1940Packed 1940 r1940Den 2448 16 1 := by decide +kernel
private theorem r1940G154 : Budget r1940Packed 1940 r1940Den 2464 16 1 := by decide +kernel
private theorem r1940G155 : Budget r1940Packed 1940 r1940Den 2480 16 1 := by decide +kernel
private theorem r1940G156 : Budget r1940Packed 1940 r1940Den 2496 16 1 := by decide +kernel
private theorem r1940G157 : Budget r1940Packed 1940 r1940Den 2512 16 1 := by decide +kernel
private theorem r1940G158 : Budget r1940Packed 1940 r1940Den 2528 16 1 := by decide +kernel
private theorem r1940G159 : Budget r1940Packed 1940 r1940Den 2544 16 1 := by decide +kernel
private theorem r1940G160 : Budget r1940Packed 1940 r1940Den 2560 16 1 := by decide +kernel
private theorem r1940G161 : Budget r1940Packed 1940 r1940Den 2576 16 1 := by decide +kernel
private theorem r1940G162 : Budget r1940Packed 1940 r1940Den 2592 16 1 := by decide +kernel
private theorem r1940G163 : Budget r1940Packed 1940 r1940Den 2608 16 1 := by decide +kernel
private theorem r1940G164 : Budget r1940Packed 1940 r1940Den 2624 16 1 := by decide +kernel
private theorem r1940G165 : Budget r1940Packed 1940 r1940Den 2640 16 1 := by decide +kernel
private theorem r1940G166 : Budget r1940Packed 1940 r1940Den 2656 16 1 := by decide +kernel
private theorem r1940G167 : Budget r1940Packed 1940 r1940Den 2672 16 1 := by decide +kernel
private theorem r1940G168 : Budget r1940Packed 1940 r1940Den 2688 16 1 := by decide +kernel
private theorem r1940G169 : Budget r1940Packed 1940 r1940Den 2704 4 0 := by decide +kernel
private theorem r1940S2304N32 : Budget r1940Packed 1940 r1940Den 2304 32 2 := @join r1940Packed 1940 r1940Den 2304 16 16 1 1 r1940G144 r1940G145
private theorem r1940S2336N32 : Budget r1940Packed 1940 r1940Den 2336 32 2 := @join r1940Packed 1940 r1940Den 2336 16 16 1 1 r1940G146 r1940G147
private theorem r1940S2368N32 : Budget r1940Packed 1940 r1940Den 2368 32 2 := @join r1940Packed 1940 r1940Den 2368 16 16 1 1 r1940G148 r1940G149
private theorem r1940S2400N32 : Budget r1940Packed 1940 r1940Den 2400 32 2 := @join r1940Packed 1940 r1940Den 2400 16 16 1 1 r1940G150 r1940G151
private theorem r1940S2432N32 : Budget r1940Packed 1940 r1940Den 2432 32 2 := @join r1940Packed 1940 r1940Den 2432 16 16 1 1 r1940G152 r1940G153
private theorem r1940S2464N32 : Budget r1940Packed 1940 r1940Den 2464 32 2 := @join r1940Packed 1940 r1940Den 2464 16 16 1 1 r1940G154 r1940G155
private theorem r1940S2496N32 : Budget r1940Packed 1940 r1940Den 2496 32 2 := @join r1940Packed 1940 r1940Den 2496 16 16 1 1 r1940G156 r1940G157
private theorem r1940S2528N32 : Budget r1940Packed 1940 r1940Den 2528 32 2 := @join r1940Packed 1940 r1940Den 2528 16 16 1 1 r1940G158 r1940G159
private theorem r1940S2560N32 : Budget r1940Packed 1940 r1940Den 2560 32 2 := @join r1940Packed 1940 r1940Den 2560 16 16 1 1 r1940G160 r1940G161
private theorem r1940S2592N32 : Budget r1940Packed 1940 r1940Den 2592 32 2 := @join r1940Packed 1940 r1940Den 2592 16 16 1 1 r1940G162 r1940G163
private theorem r1940S2624N32 : Budget r1940Packed 1940 r1940Den 2624 32 2 := @join r1940Packed 1940 r1940Den 2624 16 16 1 1 r1940G164 r1940G165
private theorem r1940S2656N32 : Budget r1940Packed 1940 r1940Den 2656 32 2 := @join r1940Packed 1940 r1940Den 2656 16 16 1 1 r1940G166 r1940G167
private theorem r1940S2688N20 : Budget r1940Packed 1940 r1940Den 2688 20 1 := @join r1940Packed 1940 r1940Den 2688 16 4 1 0 r1940G168 r1940G169
private theorem r1940S2304N64 : Budget r1940Packed 1940 r1940Den 2304 64 4 := @join r1940Packed 1940 r1940Den 2304 32 32 2 2 r1940S2304N32 r1940S2336N32
private theorem r1940S2368N64 : Budget r1940Packed 1940 r1940Den 2368 64 4 := @join r1940Packed 1940 r1940Den 2368 32 32 2 2 r1940S2368N32 r1940S2400N32
private theorem r1940S2432N64 : Budget r1940Packed 1940 r1940Den 2432 64 4 := @join r1940Packed 1940 r1940Den 2432 32 32 2 2 r1940S2432N32 r1940S2464N32
private theorem r1940S2496N64 : Budget r1940Packed 1940 r1940Den 2496 64 4 := @join r1940Packed 1940 r1940Den 2496 32 32 2 2 r1940S2496N32 r1940S2528N32
private theorem r1940S2560N64 : Budget r1940Packed 1940 r1940Den 2560 64 4 := @join r1940Packed 1940 r1940Den 2560 32 32 2 2 r1940S2560N32 r1940S2592N32
private theorem r1940S2624N64 : Budget r1940Packed 1940 r1940Den 2624 64 4 := @join r1940Packed 1940 r1940Den 2624 32 32 2 2 r1940S2624N32 r1940S2656N32
private theorem r1940S2304N128 : Budget r1940Packed 1940 r1940Den 2304 128 8 := @join r1940Packed 1940 r1940Den 2304 64 64 4 4 r1940S2304N64 r1940S2368N64
private theorem r1940S2432N128 : Budget r1940Packed 1940 r1940Den 2432 128 8 := @join r1940Packed 1940 r1940Den 2432 64 64 4 4 r1940S2432N64 r1940S2496N64
private theorem r1940S2560N128 : Budget r1940Packed 1940 r1940Den 2560 128 8 := @join r1940Packed 1940 r1940Den 2560 64 64 4 4 r1940S2560N64 r1940S2624N64
private theorem r1940S2304N256 : Budget r1940Packed 1940 r1940Den 2304 256 16 := @join r1940Packed 1940 r1940Den 2304 128 128 8 8 r1940S2304N128 r1940S2432N128
private theorem r1940S2560N148 : Budget r1940Packed 1940 r1940Den 2560 148 9 := @join r1940Packed 1940 r1940Den 2560 128 20 8 1 r1940S2560N128 r1940S2688N20
private theorem r1940S2304N404 : Budget r1940Packed 1940 r1940Den 2304 404 25 := @join r1940Packed 1940 r1940Den 2304 256 148 16 9 r1940S2304N256 r1940S2560N148
theorem r1940Part3 : Budget r1940Packed 1940 r1940Den 2304 404 25 := r1940S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
