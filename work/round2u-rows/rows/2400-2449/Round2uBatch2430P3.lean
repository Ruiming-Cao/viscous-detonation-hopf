import Round2uBatch2430Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2430G144 : Budget r2430Packed 2430 r2430Den 2304 16 1 := by decide +kernel
private theorem r2430G145 : Budget r2430Packed 2430 r2430Den 2320 16 1 := by decide +kernel
private theorem r2430G146 : Budget r2430Packed 2430 r2430Den 2336 16 1 := by decide +kernel
private theorem r2430G147 : Budget r2430Packed 2430 r2430Den 2352 16 1 := by decide +kernel
private theorem r2430G148 : Budget r2430Packed 2430 r2430Den 2368 16 3 := by decide +kernel
private theorem r2430G149 : Budget r2430Packed 2430 r2430Den 2384 16 168 := by decide +kernel
private theorem r2430G150 : Budget r2430Packed 2430 r2430Den 2400 16 51 := by decide +kernel
private theorem r2430G151 : Budget r2430Packed 2430 r2430Den 2416 16 82 := by decide +kernel
private theorem r2430G152 : Budget r2430Packed 2430 r2430Den 2432 16 40 := by decide +kernel
private theorem r2430G153 : Budget r2430Packed 2430 r2430Den 2448 16 51 := by decide +kernel
private theorem r2430G154 : Budget r2430Packed 2430 r2430Den 2464 16 59 := by decide +kernel
private theorem r2430G155 : Budget r2430Packed 2430 r2430Den 2480 16 30 := by decide +kernel
private theorem r2430G156 : Budget r2430Packed 2430 r2430Den 2496 16 60 := by decide +kernel
private theorem r2430G157 : Budget r2430Packed 2430 r2430Den 2512 16 92 := by decide +kernel
private theorem r2430G158 : Budget r2430Packed 2430 r2430Den 2528 16 46 := by decide +kernel
private theorem r2430G159 : Budget r2430Packed 2430 r2430Den 2544 16 91 := by decide +kernel
private theorem r2430G160 : Budget r2430Packed 2430 r2430Den 2560 16 100 := by decide +kernel
private theorem r2430G161 : Budget r2430Packed 2430 r2430Den 2576 16 156 := by decide +kernel
private theorem r2430G162 : Budget r2430Packed 2430 r2430Den 2592 16 159 := by decide +kernel
private theorem r2430G163 : Budget r2430Packed 2430 r2430Den 2608 16 281 := by decide +kernel
private theorem r2430G164 : Budget r2430Packed 2430 r2430Den 2624 16 296 := by decide +kernel
private theorem r2430G165 : Budget r2430Packed 2430 r2430Den 2640 16 284 := by decide +kernel
private theorem r2430G166 : Budget r2430Packed 2430 r2430Den 2656 16 391 := by decide +kernel
private theorem r2430G167 : Budget r2430Packed 2430 r2430Den 2672 16 346 := by decide +kernel
private theorem r2430G168 : Budget r2430Packed 2430 r2430Den 2688 16 11 := by decide +kernel
private theorem r2430G169 : Budget r2430Packed 2430 r2430Den 2704 4 0 := by decide +kernel
private theorem r2430S2304N32 : Budget r2430Packed 2430 r2430Den 2304 32 2 := @join r2430Packed 2430 r2430Den 2304 16 16 1 1 r2430G144 r2430G145
private theorem r2430S2336N32 : Budget r2430Packed 2430 r2430Den 2336 32 2 := @join r2430Packed 2430 r2430Den 2336 16 16 1 1 r2430G146 r2430G147
private theorem r2430S2368N32 : Budget r2430Packed 2430 r2430Den 2368 32 171 := @join r2430Packed 2430 r2430Den 2368 16 16 3 168 r2430G148 r2430G149
private theorem r2430S2400N32 : Budget r2430Packed 2430 r2430Den 2400 32 133 := @join r2430Packed 2430 r2430Den 2400 16 16 51 82 r2430G150 r2430G151
private theorem r2430S2432N32 : Budget r2430Packed 2430 r2430Den 2432 32 91 := @join r2430Packed 2430 r2430Den 2432 16 16 40 51 r2430G152 r2430G153
private theorem r2430S2464N32 : Budget r2430Packed 2430 r2430Den 2464 32 89 := @join r2430Packed 2430 r2430Den 2464 16 16 59 30 r2430G154 r2430G155
private theorem r2430S2496N32 : Budget r2430Packed 2430 r2430Den 2496 32 152 := @join r2430Packed 2430 r2430Den 2496 16 16 60 92 r2430G156 r2430G157
private theorem r2430S2528N32 : Budget r2430Packed 2430 r2430Den 2528 32 137 := @join r2430Packed 2430 r2430Den 2528 16 16 46 91 r2430G158 r2430G159
private theorem r2430S2560N32 : Budget r2430Packed 2430 r2430Den 2560 32 256 := @join r2430Packed 2430 r2430Den 2560 16 16 100 156 r2430G160 r2430G161
private theorem r2430S2592N32 : Budget r2430Packed 2430 r2430Den 2592 32 440 := @join r2430Packed 2430 r2430Den 2592 16 16 159 281 r2430G162 r2430G163
private theorem r2430S2624N32 : Budget r2430Packed 2430 r2430Den 2624 32 580 := @join r2430Packed 2430 r2430Den 2624 16 16 296 284 r2430G164 r2430G165
private theorem r2430S2656N32 : Budget r2430Packed 2430 r2430Den 2656 32 737 := @join r2430Packed 2430 r2430Den 2656 16 16 391 346 r2430G166 r2430G167
private theorem r2430S2688N20 : Budget r2430Packed 2430 r2430Den 2688 20 11 := @join r2430Packed 2430 r2430Den 2688 16 4 11 0 r2430G168 r2430G169
private theorem r2430S2304N64 : Budget r2430Packed 2430 r2430Den 2304 64 4 := @join r2430Packed 2430 r2430Den 2304 32 32 2 2 r2430S2304N32 r2430S2336N32
private theorem r2430S2368N64 : Budget r2430Packed 2430 r2430Den 2368 64 304 := @join r2430Packed 2430 r2430Den 2368 32 32 171 133 r2430S2368N32 r2430S2400N32
private theorem r2430S2432N64 : Budget r2430Packed 2430 r2430Den 2432 64 180 := @join r2430Packed 2430 r2430Den 2432 32 32 91 89 r2430S2432N32 r2430S2464N32
private theorem r2430S2496N64 : Budget r2430Packed 2430 r2430Den 2496 64 289 := @join r2430Packed 2430 r2430Den 2496 32 32 152 137 r2430S2496N32 r2430S2528N32
private theorem r2430S2560N64 : Budget r2430Packed 2430 r2430Den 2560 64 696 := @join r2430Packed 2430 r2430Den 2560 32 32 256 440 r2430S2560N32 r2430S2592N32
private theorem r2430S2624N64 : Budget r2430Packed 2430 r2430Den 2624 64 1317 := @join r2430Packed 2430 r2430Den 2624 32 32 580 737 r2430S2624N32 r2430S2656N32
private theorem r2430S2304N128 : Budget r2430Packed 2430 r2430Den 2304 128 308 := @join r2430Packed 2430 r2430Den 2304 64 64 4 304 r2430S2304N64 r2430S2368N64
private theorem r2430S2432N128 : Budget r2430Packed 2430 r2430Den 2432 128 469 := @join r2430Packed 2430 r2430Den 2432 64 64 180 289 r2430S2432N64 r2430S2496N64
private theorem r2430S2560N128 : Budget r2430Packed 2430 r2430Den 2560 128 2013 := @join r2430Packed 2430 r2430Den 2560 64 64 696 1317 r2430S2560N64 r2430S2624N64
private theorem r2430S2304N256 : Budget r2430Packed 2430 r2430Den 2304 256 777 := @join r2430Packed 2430 r2430Den 2304 128 128 308 469 r2430S2304N128 r2430S2432N128
private theorem r2430S2560N148 : Budget r2430Packed 2430 r2430Den 2560 148 2024 := @join r2430Packed 2430 r2430Den 2560 128 20 2013 11 r2430S2560N128 r2430S2688N20
private theorem r2430S2304N404 : Budget r2430Packed 2430 r2430Den 2304 404 2801 := @join r2430Packed 2430 r2430Den 2304 256 148 777 2024 r2430S2304N256 r2430S2560N148
theorem r2430Part3 : Budget r2430Packed 2430 r2430Den 2304 404 2801 := r2430S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
